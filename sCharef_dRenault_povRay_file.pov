#version 3.7;
#include "colors.inc"
#include "woods.inc"
#include "textures.inc"
#include "rad_def.inc"
#include "glass.inc"

//Choix uniter de mesure ==> mm

//Global settings

global_settings{
    assumed_gamma 2.0
    radiosity{  //Rend mieux les mat + lumiere/ombres
        //Utilisation de preset
        Rad_Settings(Radiosity_IndoorHQ,off,off)
        //Rad_Settings(Radiosity_OutdoorHQ,off,off)
    } 
    photons{count 1e4} //Rend mieux reflections / refractions
}



//Representation axes X(Blue),Y(Green),Z(Red)
    #declare axesXYZ = union{
        cylinder {
            <0, 0, 0>, <1000, 0, 0>, 10 // center of one end, center of other end, radius
            pigment{
                Blue
            }
        }
        cylinder {
            <0, 0, 0>, <0, 1000, 0>, 10 // center of one end, center of other end, radius
            pigment{
                Green
            }
        }
        cylinder {
            <0, 0, 0>, <0, 0, 1000>, 10 // center of one end, center of other end, radius
            pigment{
                Red
            }
        }
    }

// 1 - modelisation géométrique
    //Murs du salon
        #declare size_room_radius = 3000;
        #declare box_room = box{
            <-size_room_radius,-1400,-size_room_radius>,<size_room_radius,1400,size_room_radius>
        }
    //Sol
        #declare sol_mod = box{
            <-size_room_radius,-size_room_radius,-0.1>,<size_room_radius,size_room_radius,0.1>
        }
    //Fauteuil
        #declare pieds_mod = box{-80,80}
        #declare zone_assis = box{<-1140,-400,-500>/2,<1140,400,500>/2}
        #declare dossier = box{-<(1140/2),700,770-500>/2,<(1140/2),700,770-500>/2}
        #declare accoudoirs = box{-<120,550,770>/2,<120,550,770>/2}

        #declare fauteuil_mod = union{
            object{
                zone_assis
                translate<0,400/2,130>
            }
            object{
                dossier
                translate<1140/4,700/2,-500+250>
            }
            object{
                dossier
                translate<-1140/4,700/2,-500+250>
            }
            object{
                accoudoirs
                translate<-1140/2-120/2,(550/2),0>
            }
            object{
                accoudoirs
                translate<1140/2+120/2,(550/2),0>
            }
        }

    //Bibliotheque

        #declare bibli_box_mod = box {
            <-7.8, 0, -5>, <7.8, 20.6, 4.7>
        }

        #declare bibli_cut_mod = box {
            <-7.5, 0, -5>, <7.5, 20/3, 5>
        }

    //Disquettes jeux

    //Cadrans Tableaux
        #declare cadre_mod = box{<-90,-55,-10>,<90,55,10>}
        #declare verre_cadre_mod = box{<-80,-45,-0.1>,<80,45,0.1>}
        #declare image_cadre_mod = box{<0,0,0>,<1,1,1>}
    
    //Credit Tableaux
        #declare geo_txt_mod = text{
            ttf "text_format/comic_sans.TTF" "@geobird" 0.15,0
        }
        #declare soso_txt_mod = text{
            ttf "text_format/comic_sans.TTF" "@soso_coaster" 0.15,0
        }
        #declare moon_txt_mod = text{
            ttf "text_format/comic_sans.TTF" "@moongamestudios" 0.15,0
        }
    //Table (reflechissant) 1000x600x500 (x,z,y)
        #declare table_mod = box{<-500,-30,-300>,<500,30,300>}
        #declare pied_mod = box{<-50,-240,-25>,<50,240,25>}
        
        #declare hauteur_table = 500;
    //Verre
        #declare verre_mod = lathe {
            linear_spline
            6
            <0,0>
            <25.5,0>
            <39.5,80>
            <35.5,80>
            <32,12>
            <0,12>
        }
    //Bouteille
        #declare bouteille_mod = lathe {
            bezier_spline
            84 //nr points
            /*   0*/ <0, 0>, <0, 0>, <29.74706000, 0.17315639>, <31.05374600, 0.15674239>,
            /*   1*/ <31.05374600, 0.15674239>, <32.36043000, 0.14025839>, <35.61749100, 0.94882399>, <36.86424100, 4.05997930>,
            /*   2*/ <36.86424100, 4.05997930>, <38.11099100, 7.17114440>, <36.90859100, 19.38459900>, <36.90859100, 19.38459900>,
            /*   3*/ <36.90859100, 19.38459900>, <36.90859100, 19.38459900>, <32.10921500, 44.50836700>, <31.94084100, 49.90078900>,
            /*   4*/ <31.94084100, 49.90078900>, <31.77246600, 55.29320300>, <38.49702200, 112.88721000>, <39.39246600, 118.02994000>,
            /*   5*/ <39.39246600, 118.02994000>, <40.28791000, 123.17267000>, <35.45913500, 123.95351000>, <35.48923300, 128.32027000>,
            /*   6*/ <35.48923300, 128.32027000>, <35.51937300, 132.68705000>, <35.11669500, 165.66078000>, <35.46771300, 167.26390000>,
            /*   7*/ <35.46771300, 167.26390000>, <35.81871900, 168.86702000>, <38.28670800, 171.40612000>, <38.26153100, 173.76309000>,
            /*   8*/ <38.26153100, 173.76309000>, <38.23636100, 176.12003000>, <8.59056210, 232.82481000>, <8.66473170, 236.19142000>,
            /*   9*/ <8.66473170, 236.19142000>, <8.73890170, 239.55804000>, <8.81680220, 249.33418000>, <8.35424570, 249.32048000>,
            /*  10*/ <8.35424570, 249.32048000>, <7.89168920, 249.30668000>, <7.05811840, 249.27288000>, <6.62179230, 249.25768000>,
            /*  11*/ <6.62179230, 249.25768000>, <6.18546480, 249.24248000>, <6.78987050, 237.60061000>, <6.70604530, 236.02285000>,
            /*  12*/ <6.70604530, 236.02285000>, <6.62221330, 234.44509000>, <34.47033300, 176.18752000>, <34.46592100, 173.46534000>,
            /*  13*/ <34.46592100, 173.46534000>, <34.46152100, 170.74317000>, <31.12349400, 168.96402000>, <31.23116400, 167.30816000>,
            /*  14*/ <31.23116400, 167.30816000>, <31.33883200, 165.65229000>, <31.54969200, 130.91164000>, <31.77602800, 128.60245000>,
            /*  15*/ <31.77602800, 128.60245000>, <32.00235800, 126.29327000>, <35.00658800, 121.57871000>, <35.40052400, 119.18307000>,
            /*  16*/ <35.40052400, 119.18307000>, <35.79446300, 116.78742000>, <27.58972300, 55.90735900>, <27.68276500, 50.96521800>,
            /*  17*/ <27.68276500, 50.96521800>, <27.77580500, 46.02308400>, <30.87209200, 20.32137200>, <31.58600100, 18.31998800>,
            /*  18*/ <31.58600100, 18.31998800>, <32.29991200, 16.31860800>, <32.49606900, 6.99626940>, <27.00690800, 4.35583330>,
            /*  19*/ <27.00690800, 4.35583330>, <21.51774900, 1.71541870>, <0, 9.44905340>, <0, 9.44905340>,
            /*  20*/ <0, 9.44905340>, <0, 9.44905340>, <0,0>, <0,0>
        }
        #declare etiquette_mod = cylinder{
            <0,0,0>,<0,1,0>, 1
        }
        #declare etiquette_remove_mod = cylinder{
            <0,0,0>,<0,2,0>, 0.99
        }
    //Liquide bouteille
        #declare bouteille_inside_mod = lathe {
            bezier_spline
            48 //nr points
            /*   0*/ <0.02706892, 9.70706420>, <0.02706892, 9.70706420>, <18.22090400, 3.74965000>, <24.64472700, 4.03606640>,
            /*   1*/ <24.64472700, 4.03606640>, <31.06855000, 4.32248270>, <31.74957200, 13.85853800>, <31.08095300, 18.93862000>,
            /*   2*/ <31.08095300, 18.93862000>, <30.41233400, 24.01870200>, <27.33809000, 45.67571800>, <27.19186400, 47.52570500>,
            /*   3*/ <27.19186400, 47.52570500>, <27.04563800, 49.37569200>, <27.28835400, 55.20423700>, <27.66585400, 58.08931700>,
            /*   4*/ <27.66585400, 58.08931700>, <28.04335900, 60.97439700>, <32.14049300, 92.84089100>, <33.07430900, 102.09077000>,
            /*   5*/ <33.07430900, 102.09077000>, <34.00812500, 111.34066000>, <34.77661400, 117.11876000>, <34.45430700, 119.90529000>,
            /*   6*/ <34.45430700, 119.90529000>, <34.13200000, 122.69182000>, <31.33068900, 126.21615000>, <31.21532000, 129.28655000>,
            /*   7*/ <31.21532000, 129.28655000>, <31.09995200, 132.35695000>, <30.64166600, 165.96079000>, <30.62479500, 167.89869000>,
            /*   8*/ <30.62479500, 167.89869000>, <30.60792500, 169.83658000>, <33.86039300, 171.70459000>, <33.74724000, 173.62893000>,
            /*   9*/ <33.74724000, 173.62893000>, <33.63408700, 175.55327000>, <29.17623700, 184.80289000>, <28.94192200, 185.21508000>,
            /*  10*/ <28.94192200, 185.21508000>, <28.70760700, 185.62728000>, <0.01199216, 185.26818000>, <0.01199216, 185.26818000>,
            /*  11*/ <0.01199216, 185.26818000>, <0.01199216, 185.26818000>, <0.02706892, 9.70706420>, <0.02706892, 9.70706420>
        }
    //Mannettes

    //TV (ref TV LG OLED B4 | 2024 | 65'' (164 cm) )
        // Sans pied: 1 449 x 832 x 45,9 
        #declare tv_mod = box{<-724.5,-416,-22.95>,<724.5,416,22.95>}
        #declare ecran_mod = box{<0,0,0>,<1,1,1>}

    //Console (insp: Xbox Series X => 151*301*151)
        #declare console_mod = box{<-75.5,-150.5,-75.5>,<75.5,150.5,75.5>}
        //Holes
        #declare size_holes = 4;
        #declare height_holes = 5;
        #declare console_holes_mod = cylinder{<0,-height_holes,0>,<0,height_holes,0>,size_holes}
        //Blue ray = 120mm de dimaetre
        #declare console_cd_mod = box{<-70,-70,-5>,<70,70,5>}
        //Power button
        #declare console_power_mod = box{<0,0,0>,<1,1,1>}
        //Eject button
        #declare console_eject_noHole_mod = cylinder{<-1,0,0>,<1,0,0>, 1}
        #declare console_eject_hole_mod = cylinder{<-2,0,0>,<2,0,0>, 0.85}
    
    //Cable
        #declare cable_mod = prism {
            linear_sweep
            bezier_spline
            1.0, //top
            0.0, //bottom
            64 //nr points
            /*   0*/ <0.00413411, 0.00361414>, <0.00413411, 0.00361414>, <1.24835520, 0.01085526>, <1.24835520, 0.01085526>,
            /*   1*/ <1.24835520, 0.01085526>, <1.24835520, 0.01085526>, <1.24835520, 0.24967105>, <1.24835520, 0.24967105>,
            /*   2*/ <1.24835520, 0.24967105>, <1.48139100, 0.24199505>, <1.38290850, 0.24068305>, <2.77089950, 0.25632205>,
            /*   3*/ <2.77089950, 0.25632205>, <4.15889050, 0.27196135>, <4.81141080, 1.45950480>, <4.81973670, 2.23618430>,
            /*   4*/ <4.81973670, 2.23618430>, <4.83131170, 12.18763300>, <4.92852340, 28.96939200>, <4.89159070, 32.09125100>,
            /*   5*/ <4.89159070, 32.09125100>, <4.89159070, 32.09125100>, <5.21717590, 32.10490100>, <5.21717590, 32.10490100>,
            /*   6*/ <5.21717590, 32.10490100>, <5.21717590, 32.10490100>, <5.20685290, 33.62110500>, <5.20685290, 33.62110500>,
            /*   7*/ <5.20685290, 33.62110500>, <5.20685290, 33.62110500>, <4.00536040, 33.60181500>, <4.00536040, 33.60181500>,
            /*   8*/ <4.00536040, 33.60181500>, <4.00536040, 33.60181500>, <4.00896040, 32.09905400>, <4.00896040, 32.09905400>,
            /*   9*/ <4.00896040, 32.09905400>, <4.00896040, 32.09905400>, <4.36131960, 32.09405400>, <4.36131960, 32.09405400>,
            /*  10*/ <4.36131960, 32.09405400>, <4.36131960, 32.09405400>, <4.21767980, 3.12114060>, <4.20379900, 2.24555140>,
            /*  11*/ <4.20379900, 2.24555140>, <4.18992130, 1.36990320>, <3.59607880, 0.71719326>, <2.76809230, 0.69473685>,
            /*  12*/ <2.76809230, 0.69473685>, <1.94010580, 0.67228045>, <1.23750030, 0.69473685>, <1.23750030, 0.69473685>,
            /*  13*/ <1.23750030, 0.69473685>, <1.23750030, 0.69473685>, <1.23750030, 0.91184208>, <1.23750030, 0.91184208>,
            /*  14*/ <1.23750030, 0.91184208>, <1.23750030, 0.91184208>, <0.00292326, 0.89973908>, <0.00292326, 0.89973908>,
            /*  15*/ <0.00292326, 0.89973908>, <0.00292326, 0.89973908>, <0.00413411, 0.00361414>, <0.00413411, 0.00361414>
        }

    //Meuble TV (insp: https://www.menzzo.fr/meuble-tv-suspendu-isaiah-l160cm-bois-clair.html)
        #declare meuble_noHole_mod = box{<-170,-170,-850>,<170,170,850>}
        #declare meuble_hole_mod = box{<-180,-140,-820>,<180,140,820>}
        #declare meuble_separation_mod = box{<-170,-170,-10>,<170,170,10>}
        #declare meuble_pieds_mod = box{<-30,-240,-50>,<30,240,50>}

    //Objets decoratifs
        //Cube de brique
        #declare barre = box{<-45,-7.5,-7.5>,<45,7.5,7.5>}

        //Boule Terre / Mars
        #declare boule=sphere{<0,0,0>,1}

        //Stylo Verre
        #declare G_Capuchon = cylinder{<0,0,0>,<0,58,0>,(14/2)}
        #declare G_Corps = cylinder{<0,0,0>,<0,82,0>,(12/2)}
        #declare G_Pastille = cylinder{<0,0,0>,<0,2,0>,(11/2)}

        #declare G_verre = lathe {
            linear_spline
            6
            <0,0>
            <25.5,0>
            <39.5,80>
            <35.5,80>
            <32,12>
            <0,12>
        }

        //Cube trouer a chenfrain
        #declare UCube = box{<-1,-1,-1>,<1,1,1>}
        #declare UCone = cone{<0,0,-1>,1,<0,0,1>,0}
        #declare UCylindre = cylinder{<0,0,-2>,<0,0,2>,1}

        #declare largeurChanfrein = 0.3;
        #declare CubeChanfrein = object{
            UCube
            scale 7.5/2*1.414 -largeurChanfrein/2
        }

        #declare chanf1 = intersection{
            object {UCube scale <3.75,3.75,3.75>}
            object {CubeChanfrein rotate x*45}
        }

        #declare chanf2 = intersection{
            object {chanf1}
            object {CubeChanfrein rotate y*45}
        }

        #declare chanf3 = intersection{
            object {chanf2}
            object {CubeChanfrein rotate z*45}
        }

        #declare cube_cylindre1 = difference{
            //object {Objet translate rotate scale} (pour rotate, 1 axe a la fois)
            object{chanf3}
            object{UCylindre
                scale<2.85,2.85,2.85>
            }
        }

        #declare cube_cylindre2 = difference{
            object{cube_cylindre1
                rotate <0,90,0>
            }
            object{UCylindre
                scale<2.85,2.85,2.85>
            }
        }

        #declare cube_chenfrain_cylindre_mod = difference{
            object{cube_cylindre2}
            object{UCylindre
                rotate<90,0,0>
                translate<0,4,0>
                scale<0.75,0.75,0.75>
            }
        }


// 2 - Materiaux

    //Basic:

    #declare m_basic_white = material{
        texture{pigment{White}}
    }

    //Murs du salon
    #declare m_walls = material{
        texture{
            pigment{
                rgb 0.4
            }
            finish{
                ambient 0.1
                diffuse 0.7
                reflection 0.05
                specular 0.05
                roughness 0.05
            }
            normal {crackle 0.6 scale .06}
        }
    }

    //Sol   
    #declare m_sol = material{  //Material credits: garybaldi  - https://www.istockphoto.com/fr/illustrations/carrelage-texture
        texture{
            pigment{
                image_map{
                    "images/tuile_sol.bmp"
                    map_type 0
                }
            }
            finish{
                ambient 0.1
                diffuse 0.6
                reflection 0.05
                specular 0.05
                roughness 1e-2
            }
            scale 3000*2
        }
    }
    //Fauteuil
        #declare m_fauteuil = material{
            texture{
                pigment{
                    White*0.4
                }
                finish{
                    ambient 0.1
                    diffuse 0.6
                    roughness 0.05
                }
                normal{
                    quilted turbulence 0.2 scale 20
                }
            }
        }
        #declare m_pieds_fauteuil = material{
            texture{
                T_Wood14
                scale 70
            }
            rotate<90,0,0>
        }
    
    //Meuble bibliotheque
        #declare m_biblio = material{
            texture{
                T_Wood14
                finish{
                    ambient 0.1
                    diffuse 0.75
                    reflection 0.08
                    specular 0.01 
                    roughness 1e-2  
                }
                normal {crackle 0.8 scale .05}
            }
            scale 3
            rotate<90,180,0>
        }

    //Cadrans Tableaux
        #declare m_cadre = material{
            texture{
                pigment{
                    DMFWood3
                    scale 30
                    rotate <90,0,90>
                }
                finish{
                    ambient 0.2
                    diffuse 0.75
                    reflection 0.08
                    specular 0.01
                    roughness 0.01
                    
                }
            }
        }

        #declare m_cadre_verre = material{
            texture{
                pigment{
                    color rgb 1 filter 0.99
                }
                finish{
                    reflection 0.1
                    ambient 0.05
                    diffuse 0.1
                    specular 0.1
                    roughness 1e-2 
                    
                }
            }
            interior { 
                ior 1.3
            }
        }

        #declare m_cadre_image1 = material{
            texture{
                pigment{
                    image_map{
                        jpeg"images/ori_spirit_tree.jpg"
                        map_type 0
                    }
                }
                finish{
                    ambient 0.2
                    diffuse 0.6
                    reflection 0.05
                }
            }
        }

        #declare m_cadre_image2 = material{
            texture{
                pigment{
                    image_map{
                        png "images/geo_art.png"
                        map_type 0
                    }
                }
                finish{
                    ambient 0.2
                    diffuse 0.6
                    reflection 0.05
                }
            }
        }

        #declare m_cadre_image3 = material{
            texture{
                pigment{
                    image_map{
                        jpeg"images/taron.jpg"
                        map_type 0
                    }
                }
                finish{
                    ambient 0.2
                    diffuse 0.6
                    reflection 0.05
                }
            }
        }
    //Table (reflechissant)
        #declare m_table = material{
            texture{
                T_Wood7
                finish{
                    ambient 0.1
                    diffuse 0.7
                    reflection 0.13  
                    specular 0.05
                    roughness 1e-2  
                }
                normal{
                    crackle 0.6 scale 0.5
                }
                scale 200
                rotate<0,90,0>
            }
        }
        #declare m_pieds = material{
            texture{
                T_Wood7
                finish{
                    ambient 0.1
                    diffuse 0.75    
                }
                normal{
                    crackle 0.5
                }
                scale 75
                rotate<90,90,0>
            }
        }
    //Verre
        #declare m_verre = material{
            texture{
                pigment { color rgb 0.9 filter .95 } //filter = alpha
            }
            interior { ior 1.4 } //Indice de refraction
        }
    //Bouteille
        #declare m_bouteille = material{
            texture{
                pigment { White*0.95 filter .95 } //filter = alpha
            }
            interior { ior 1.57 } //Indice de refraction
        }
        #declare m_etiquette = material{
            texture{
                pigment{
                    image_map{
                        png "images/etiquette_coca.png"
                        map_type 2
                    }
                }
            }
        }
    //Liquide bouteille
        #declare m_bouteille_inside = material{
            texture {
                pigment {
                    rgb <1,0.5,0>*0.5 filter .90
                }
                finish{
                    reflection 0.3
                }
            }
            interior{
                ior 1.3
            }
        }

    //TV
        #declare m_tv = material{
            texture{pigment{rgb 0.1 filter 0.98}}
        }
        #declare m_tv_image = material{
            texture{
                pigment{
                    image_map{
                            jpeg"images/ori_tv.jpg"
                            map_type 0
                        }
                }
                finish{
                    ambient 0.1
                    diffuse 0.7
                    reflection 0.2
                }
            }
        }
        #declare m_verre_tv = material{
            texture{
                pigment{
                    color rgb 1 filter 0.99
                }
                finish{
                    reflection 0.85
                    ambient 0.05
                    diffuse 0.1
                    specular 0.03
                    roughness 1e-2 
                }
            }
            interior { 
                ior 1.3
            }
        }
    //Console
        #declare m_console = material{
            texture{
                pigment{White*0.09}
                finish{
                    ambient 0.1
                    diffuse 0.8
                }
                normal{
                    crackle 0.4
                }
            }
        }
        #declare m_console_holes = material{
            texture{
                pigment{White*0.03}
                finish{
                    ambient 0.1
                    diffuse 0.8
                }
                normal{
                    crackle 0.4
                }
            }
        }
        #declare m_console_power = material{
            texture{
                pigment{
                    image_map{
                        png "images/xbox_logo.png"
                        map_type 0
                    }
                }
                finish{
                    ambient 0.1
                    diffuse 0.8
                    specular 0.05
                    roughness 1e-2
                }
                normal{
                    crackle 0.4
                }
            }
        }

    //Cable
        #declare m_cable = material{
            texture{
                pigment{White*0.2}
                finish{
                    ambient 0.2
                    diffuse 0.8
                }
                normal{crackle 0.3}
            }
        }

    //Meuble TV
        #declare m_meuble_bois = material{
            texture{
                T_Wood9
                finish{
                    ambient 0.1
                    diffuse 0.75
                    reflection 0.07
                    specular 0.01
                    roughness 1e-2
                }
                normal{
                    crackle 0.5 scale 0.5
                }
                scale 300
            }
        }

    //Objets decoratifs
        //Cube de brique
        #declare m_bois = material{
            texture{
                pigment{
                    Cherry_Wood
                }
                finish{
                    ambient 0.1
                    diffuse 0.8
                    reflection 0.07
                }
                normal{
                    crackle 0.5 scale 0.5
                }
            }
        }
        //Boule Terre / Mars
        #declare m_earth=material{
            texture{
                pigment{
                    image_map{
                        "images/2k_earth_daymap.jpg"
                        map_type 1
                    }
                }
                finish{
                    ambient 0.1
                    diffuse 0.86
                    reflection 0.03
                }
            }
        }
        #declare m_mars=material{
            texture{
                pigment{
                    image_map{
                        jpeg "images/2k_mars.jpg"
                        map_type 1
                    }
                }
                finish{
                    ambient 0.1
                    diffuse 0.86
                    reflection 0.03
                }
            }
        }
        //Stylos Verre
        #declare M_PlastiqueBlanc = material{
            texture{pigment{White}}
        }

        #declare M_PlastiqueRouge = material{
            texture{pigment{Red}}
        }

        #declare M_PlastiqueBleu = material{
            texture{pigment{Blue}}
        }

        #declare M_PlastiqueNoir = material{
            texture{pigment{Black}}
        }

        #declare M_PlastiqueVert = material{
            texture{pigment{Green}}
        }

        #declare M_PlastiqueMarron = material{
            texture{pigment{Brown}}
        }

        //Cube trouer a chenfrain
        #declare m_cube_chenfrain = material{
            texture{
                T_Wood22
                finish{
                    reflection 0.1
                    ambient 0.1
                    diffuse 0.7
                }
                scale 20
            }
        }
// 3 - Habillage

    //Murs
        #declare room_noSol = object{box_room material{m_walls}}

    //Sol
        #declare sol = object{sol_mod material{m_sol}}
    //Fauteuil
        #declare fauteuil_noPieds = object{fauteuil_mod material{m_fauteuil}}
        #declare fauteuil_pied = object{pieds_mod material{m_pieds_fauteuil}}
    //Meuble bibliotheque
        #declare bibli_box = object{bibli_box_mod material{m_biblio}}
        #declare bibli_cut = object{bibli_cut_mod material{m_biblio}}

    //Disquettes jeux

    //Cadrans Tableaux
        #declare cadre_noHole = object{cadre_mod material{m_cadre}}
        #declare cadre_verre = object{verre_cadre_mod material{m_cadre_verre}}
        #declare cadre_image1 = object{image_cadre_mod material{m_cadre_image1}}
        #declare cadre_image2 = object{image_cadre_mod material{m_cadre_image2}}
        #declare cadre_image3 = object{image_cadre_mod material{m_cadre_image3}}

    //Credit Tableaux
        #declare geo_txt = object{geo_txt_mod material{m_basic_white}}
        #declare soso_txt = object{soso_txt_mod material{m_basic_white}}
        #declare moon_txt = object{moon_txt_mod material{m_basic_white}}
    //Table (reflechissant)
        #declare table = object{table_mod material{m_table}}
        #declare pied_table = object{pied_mod material{m_pieds}}

    //Verre
        #declare verre = object{verre_mod material{m_verre}}
    //Bouteille
        #declare bouteille= object{bouteille_mod material{m_bouteille}}
        #declare etiquette_full = object{etiquette_mod material{m_etiquette}}
    //Liquide bouteille
        #declare liquide = object{bouteille_inside_mod material{m_bouteille_inside}}
    //Mannettes

    //TV
        #declare tv_boite= object{tv_mod material{m_tv}}
        #declare ecran = object{ecran_mod material{m_tv_image}}
    //Console
        //main
        #declare console_noHoles = object{console_mod material{m_console}}
        //holes
        #declare console_holes = object{console_holes_mod material{m_console_holes}}
        //Blue Ray
        #declare console_cd = object{console_cd_mod material{m_console_holes}}
        //Power
        #declare console_power = object{console_power_mod material{m_console_power}}
        //Eject
        #declare console_eject_noHole = object{console_eject_noHole_mod material{m_console_holes}}
        #declare console_eject_hole = object{console_eject_hole_mod material{m_console_holes}}
    //Cable
        #declare cable = object{cable_mod material{m_cable}}

    //Meuble TV
        #declare meuble_noHole = object{meuble_noHole_mod material{m_meuble_bois}}
        #declare meuble_hole = object{meuble_hole_mod material{m_meuble_bois}}
        #declare meuble_separation = object{meuble_separation_mod material{m_meuble_bois}}
        #declare meuble_pieds = object{meuble_pieds_mod material{m_meuble_bois}}

    //Objets decoratifs
        //Cube de brique
        #declare barre_bois = object{barre material{m_bois}}
        //Boule Terre / Mars
        #declare earth = object{boule material{m_earth}}
        #declare mars = object{boule material{m_mars}}
        //Stylos Verre
        #declare CorpsBlanc = object{G_Corps material{M_PlastiqueBlanc}}

        #declare CapuchonBleu = object {G_Capuchon material {M_PlastiqueBleu}}
        #declare PastilleBleu = object{G_Pastille material {M_PlastiqueBleu}}

        #declare CapuchonRouge = object {G_Capuchon material {M_PlastiqueRouge}}
        #declare PastilleRouge = object{G_Pastille material {M_PlastiqueRouge}}

        #declare CapuchonVert = object {G_Capuchon material {M_PlastiqueVert}}
        #declare PastilleVert = object{G_Pastille material {M_PlastiqueVert}}

        #declare CapuchonNoir = object {G_Capuchon material {M_PlastiqueNoir}}
        #declare PastilleNoir = object{G_Pastille material {M_PlastiqueNoir}}

        #declare verre = object{G_verre material{m_verre}}

        //Cube trouer a chenfrain
        #declare cube_chenfrain_cylindre = object{cube_chenfrain_cylindre_mod material{m_cube_chenfrain}}

// 4 - Assemblage
    //Salle
    #declare room = union{
        object{
            room_noSol
        }
        object{
            sol
            rotate<90,0,0>
            translate<0,-1400,0>
        }
    }
    //Fauteuil (assemblage pour Pieds)
        #declare fauteuil = union{
            object{
                fauteuil_noPieds
                translate<0,160,0>
            }
            object{
                fauteuil_pied
                translate<(1360/2-90),80,(770/2-90)>
            }
            object{
                fauteuil_pied
                translate<-(1360/2-90),80,(770/2-90)>
            }
            object{
                fauteuil_pied
                translate<(1360/2-90),80,-(770/2-90)>
            }
            object{
                fauteuil_pied
                translate<-(1360/2-90),80,-(770/2-90)>
            }
        }

    //Meuble bibliotheque
        #declare bibli_cuts = union {
            object { bibli_cut translate <0, 19.5/3, 0> }
            object { bibli_cut translate <0, (2 * 20)/3, 0> }
        }

        #declare bibli_core = difference  {
            object { bibli_box  }
            object { bibli_cuts }
        }
    
    //Disquettes jeux

    //Cadrans Tableaux
        #declare cadre1 = union{
            difference{
                object{
                    cadre_noHole
                }
                object{
                    cadre_verre
                    scale<0,0,60>
                    translate<0,0,4>
                }
            }
            object{
                cadre_verre
                translate<0,0,9>
                photons{
                    target
                    reflection on
                    refraction on
                }
            }
            object{
                cadre_image1
                scale<160,90,0.01>
                rotate<0,180,0>
                translate<80,-45,2>
            }
            object{
                moon_txt
                scale 7
                rotate<0,180,0>
                translate<70,-52,11>
            }
        }

        #declare cadre2 = union{
            difference{
                object{
                    cadre_noHole
                }
                object{
                    cadre_verre
                    scale<0,0,60>
                    translate<0,0,4>
                    photons{
                        target
                        reflection on
                    }
                }
            }
            object{
                cadre_verre
                translate<0,0,9>
                photons{
                    target
                    reflection on
                    refraction on
                }
            }
            object{
                cadre_image2
                scale<160,90,0.01>
                rotate<0,180,0>
                translate<80,-45,2>
                photons{
                    target
                    reflection on
                }
            }
            object{
                geo_txt
                scale 7
                rotate<0,180,0>
                translate<70,-52,11>
            }
        }

        #declare cadre3 = union{
            difference{
                object{
                    cadre_noHole
                }
                object{
                    cadre_verre
                    scale<0,0,60>
                    translate<0,0,4>
                }
            }
            object{
                cadre_verre
                translate<0,0,9>
                photons{
                    target
                    reflection on
                    refraction on
                }
            }
            object{
                cadre_image3
                scale<160,90,0.01>
                rotate<0,180,0>
                translate<80,-45,2>
                photons{
                    target
                    reflection on
                }
            }
            object{
                soso_txt
                scale 7
                rotate<0,180,0>
                translate<70,-52,11>
            }
        }
    //Table & Pied (reflechissant)
        #declare table_pied = union{
        object{
            table
            translate <0,hauteur_table-30,0>
            photons{
                target
                reflection on
                refraction off
            }
        }
        object{
            pied_table
            translate <445,240,270>
        }
        object{
            pied_table
            translate <-445,240,270>
        }
        object{
            pied_table
            translate <445,240,-270>
        }
        object{
            pied_table
            translate <-445,240,-270>
        }
    }

    //Bouteille & Liquide bouteille
        #declare etiquette = difference{
            object{etiquette_full}
            object{
                etiquette_remove_mod
            }
        }
        #declare bouteille_coca = union{
            object{
                bouteille
                photons{
                    target
                    reflection on
                    refraction on
                    collect off
                }
            }
            object{
               etiquette
               rotate<0,0,0>
               scale<38,38,38>
               translate<0,129,0> 
            }
            object{
                liquide
                photons{
                    target
                    reflection on
                    refraction on
                    pass_through
                }
            }
        }

    //Table Verre Bouteille
        #declare table_verre_bouteille = union{
            object{table_pied}
            object{
                verre
                translate<-300,hauteur_table,0>
                photons{
                    target
                    reflection on
                    refraction on
                    collect off
                }
            }
            object{
                verre
                translate<-100,hauteur_table,-200>
                photons{
                    target
                    reflection on
                    refraction on
                    collect off
                }
            }
            object{
                verre
                translate<100,hauteur_table,-100>
                photons{
                    target
                    reflection on
                    refraction on
                    collect off
                }
            }
            object{
                verre
                translate<300,hauteur_table,-150>
                photons{
                    target
                    reflection on
                    refraction on
                    collect off
                }
            }
            object{
                bouteille_coca
                scale 1.5
                translate<-250,hauteur_table,150>
            }
        }

    //Mannettes

    //TV
        #declare tv = union{
            difference {
                object{
                    tv_boite
                }
                object{
                    ecran
                    material{
                        m_tv
                    }
                    rotate<0,180,0>
                    scale<704.5*2,396*2,23>
                    translate<704.5,-396,23>
                }
            }
            object{
                ecran
                rotate<0,180,0>
                scale<704.5*2,396*2,0.025*2>
                translate<704.5,-396,20>
                photons{
                    target
                    reflection on
                }
            }
            object{
                ecran
                material{
                    m_verre_tv
                }
                rotate<0,180,0>
                scale<704.5*2,396*2,0.025*2>
                translate<704.5,-396,23>
                photons{
                    target
                    reflection on
                    refraction on
                }
            }
        }

    //Console
        #declare console = union{
            difference{
                //main
                object{
                    console_noHoles
                }
                //Holes
                #declare Xcount = -75.5 + size_holes + 5;
                #while (Xcount < 75.5)
                    #declare Zcount = -75.5 + size_holes + 5;
                    #while (Zcount < 75.5)
                        object{
                            console_holes
                            translate<Xcount,151-height_holes,Zcount>
                        }
                        #declare Zcount = Zcount + size_holes + 5;
                    #end
                    #declare Xcount = Xcount + size_holes + 5;
                #end
                //Bluray
                object{
                    console_cd
                    translate<6,-150+80,-65>
                }
                //Eject
                difference{
                    object{
                        console_eject_noHole
                    }
                    object{
                        console_eject_hole
                    }
                    scale 5
                    translate<75,8,-65>
                }
            }
            //Power
            object{
                    console_power
                    scale <17,17,0.05>
                    rotate<0,-90,0>
                    translate<75.6,150-30,-65>
            }
        }

    //Cable


    //Meuble TV
        #declare meuble = union{
            union{
                difference{
                    object{
                        meuble_noHole
                    }
                    object{
                        meuble_hole
                    }
                }
                object{
                    meuble_separation
                    translate<0,0,(2*(2*840)/6)-840 >
                }
                object{
                    meuble_separation
                    translate<0,0,(4*(2*840)/6)-840 >
                }
                translate<0,170,0>
            }
            object{
                meuble_pieds
                translate<-(170-30),-240,-(850-50)>
            }
            object{
                meuble_pieds
                translate<(170-30),-240,-(850-50)>
            }
            object{
                meuble_pieds
                translate<-(170-30),-240,(850-50)>
            }
            object{
                meuble_pieds
                translate<(170-30),-240,(850-50)>
            }

        }

    //Objets decoratifs
        //Cube de brique
        #declare union2_barre_in1 = union{
            object{
                barre_bois
                rotate<0,0,0>
                translate<0,0,-7.5>
            }
            object{
                barre_bois
                rotate<0,0,0>
                translate<0,0,7.5>
            }
        }
        #declare line2_of_barre = union{
            object{
                union2_barre_in1
                rotate<0,0,0>
                translate<0,0,-22.5>
            }
            object{
                union2_barre_in1
                rotate<0,0,0>
                translate<0,0,22.5>
            }
        }

        #declare casse_tete_bois = union{
            object{
                line2_of_barre
                translate<0,-45+22.5,0>
            }
            object{
                line2_of_barre
                translate<0,45-22.5,0>
            }
            object{
                line2_of_barre
                rotate<90,90,0>
                translate<22.5,0,0>
            }
            object{
                line2_of_barre
                rotate<90,90,0>
                translate<-22.5,0,0>
            }
            object{
                line2_of_barre
                rotate<0,90,0>
                rotate<90,0,0>
                translate<0,0,22.5>
            }
            object{
                line2_of_barre
                rotate<0,90,0>
                rotate<90,0,0>
                translate<0,0,-22.5>
            }
            translate<0,45,0>
        }

        //Stylos Verre

        #declare CrayonRouge = union{
            object{PastilleRouge}
            object{CorpsBlanc translate <0,2,0>}
            object{CapuchonRouge translate <0,2+82,0>}
        }
        #declare CrayonVert = union{
            object{PastilleVert}
            object{CorpsBlanc translate <0,2,0>}
            object{CapuchonVert translate <0,2+82,0>}
        }
        #declare CrayonBleu = union{
            object{PastilleBleu}
            object{CorpsBlanc translate <0,2,0>}
            object{CapuchonBleu translate <0,2+82,0>}
        }
        #declare CrayonNoir = union{
            object{PastilleNoir}
            object{CorpsBlanc translate <0,2,0>}
            object{CapuchonNoir translate <0,2+82,0>}
        }

        #declare stylos_verre = union{
            object{
                verre
                photons{
                    target
                    reflection on
                    refraction on
                }
            }
            union{
                object{
                    CrayonNoir
                    rotate<0,10,30>
                    translate<17,11/2,-10>
                }
                object{
                    CrayonVert
                    rotate<25,-60,0>
                    translate<5,11/2,7>
                }
                object{
                    CrayonBleu
                    rotate<0,10,-40>
                    translate<-25,11/2,0>
                }
                object{
                    CrayonRouge
                    rotate<-20,30,0>
                    translate<17,11/2,0>
                }
                translate<0,12,0>
            }
        }
// 5 - Mise en scène

    //Placement des objets sur la scene
        //Salle
        object{
            room
            rotate<0,90,0>
            translate<0,1400,0>
            photons{
                reflection on
                refraction off
            }
        }

        //Table / Verre / Bouteille
        object{
            table_verre_bouteille
            rotate<0,90,0>
            translate<800,0,0>
        }

        //TV
        object{
            tv
            scale 1.3
            rotate<0,-90,0>
            translate<size_room_radius-22.95,1300,0>
        }

        //Cadres
        object{
            cadre3
            scale<5.2,5.2,3>
            rotate<0,-90,0>
            translate<size_room_radius-30,2300,1500>
        }
        object{
            cadre1
            scale<5.2,5.2,3>
            rotate<0,-90,0>
            translate<size_room_radius-30,2300,0>
        }
        object{
            cadre2
            scale<5.2,5.2,3>
            rotate<0,-90,0>
            translate<size_room_radius-30,2300,-1500>
        }

        //Meuble TV
        object{
            meuble
            translate<size_room_radius-300,240,0>
        }

        //Console
        object{
            console
            rotate <-90,180,0>
            translate<size_room_radius-75.5-300,270+75.51,-650>
        }
        
        //Biblotheque
        object{
            bibli_core
            rotate<0,-90,0>
            scale <90,80,70>
            translate<size_room_radius-(7.6*90)-100,0,1900>
        }

        //Cable
        object{
            cable
            rotate<-90,0,0>
            scale <65,20,50>
            translate<size_room_radius-310,270+75.51,-705>
        }

        //Fauteuil
        object{
            fauteuil
            rotate<0,90,0>
        }

        // Objets decoratif
        object{
            earth
            scale 100
            translate<size_room_radius-(7.6*90)-400,(19/3)*80+117,2100>
            photons{
                target
                reflection on
                refraction off
            }
        }
        object{
            mars
            scale 100
            translate<size_room_radius-(7.6*90)-400,(19*2/3)*80+150,1900>
            photons{
                target
                reflection on
                refraction off
            }
        }
        object{
            casse_tete_bois
            scale 2
            translate<size_room_radius-(7.6*90)-400,(19/3)*80+15,1700>
        }
        object{
            cube_chenfrain_cylindre
            scale 20
            translate<size_room_radius-90-300,270+70,0>
        }
        object{
            stylos_verre
            scale 1.5
            translate<size_room_radius-90-300,270,500>
        }
    //Lumieres
        //Light pour la camera
        light_source{
            <2990,2990,2990>
            White*0.7
            spotlight
            jitter
            point_at <1000,1000,-100>
            radius 10
            falloff 30
            photons{
                reflection on
                refraction on
            }
        }
        light_source{
            <-2990,2990,-2990>
            White*0.7
            spotlight
            point_at <1000,1000,-100>
            radius 10
            falloff 30
            jitter
            photons{
                reflection on
                refraction on
            }
        }
        light_source{
            <-1000,2800,1000>
            White*0.7
            spotlight
            jitter
            point_at <1000,1000,-100>
            radius 30
            falloff 70
            photons{
                reflection on
                refraction on
            }
        }
        //Ambi Light TV
        light_source{
            <size_room_radius-75.5-200,1330,-1200>
            rgb <0.2,0.2,1>*2
            spotlight
            jitter
            point_at <4000,1330,-1500>
            radius 65
            falloff 70
            photons{
                reflection on
                refraction on
            }
        }
        light_source{
            <size_room_radius-75.5-200,1330,1200>
            rgb <1,0.4,0.7>*2
            spotlight
            jitter
            point_at <4000,1330,1500>
            radius 65
            falloff 70
            photons{
                reflection on
                refraction on
            }
        }
        //Light salle
        light_source{
            <-2990,2800,0>
            White*0.35
            spotlight
            jitter
            point_at <0,1000,2900>
            radius 20
            falloff 70
            photons{
                reflection on
                refraction on
            }
        }

        light_source{
            <-2000,2800,0>
            White*0.35
            spotlight
            jitter
            point_at <2000,1000,0>
            radius 20
            falloff 70
            photons{
                reflection on
                refraction on
            }
        }

    //Camera
        camera{
            right x * image_width/image_height
            up y * 1
            //Vu général
                //location <-2000,1000,-1000>
                //look_at <1000,1000,-100>
            //Vu scene rendu
                location <-50,700,-350>
                look_at <3000,900,350>
            //Optique
                focal_point <910,820,210> //Point Focus
                aperture 20               //Niveau Flou
                blur_samples 4            //Samples
                angle 90
        }
    
        //Representation point a focus
    /*
        box{
            -1,1
            scale <10,100,10>
            translate<910,820,210> 
        }
    
        //Reperages XYZ
        object{
            axesXYZ
        }
    */

//Render command: povray final_render.pov antialias=true Width=3840 Height=2160