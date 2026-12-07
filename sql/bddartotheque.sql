-- phpMyAdmin SQL Dump
-- version 3.4.9
-- http://www.phpmyadmin.net
--
-- Client: localhost
-- Généré le : Lun 26 Octobre 2015 à 09:16
-- Version du serveur: 5.5.20
-- Version de PHP: 5.3.9

SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Base de données: `bddartotheque`
--
CREATE DATABASE IF NOT EXISTS `bddartotheque` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `bddartotheque`;
-- --------------------------------------------------------

--
-- Structure de la table `adherent`
--

CREATE TABLE IF NOT EXISTS `adherent` (
  `idAdh` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `titreAdh` varchar(1) CHARACTER SET latin1 NOT NULL DEFAULT '',
  `nomAdh` varchar(30) CHARACTER SET latin1 NOT NULL DEFAULT '',
  `prenomAdh` varchar(30) CHARACTER SET latin1 NOT NULL DEFAULT '',
  `telephoneAdh` varchar(14) CHARACTER SET latin1 NOT NULL,
  `adrrueAdh` varchar(50) CHARACTER SET latin1 NOT NULL DEFAULT '',
  `codepostalAdh` varchar(5) NOT NULL,
  `villeAdh` varchar(50) CHARACTER SET latin1 NOT NULL DEFAULT '',
  `emailAdh` varchar(100) CHARACTER SET latin1 NOT NULL DEFAULT '',
  `loginAdh` varchar(20) NOT NULL,
  `motdepasseAdh` varchar(12) CHARACTER SET latin1 NOT NULL DEFAULT '',
  `datePremiereAdh` date NOT NULL,
  `dateLimiteAdh` date NOT NULL,
  PRIMARY KEY (`idAdh`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=13 ;

--
-- Contenu de la table `adherent`
--

INSERT INTO `adherent` (`idAdh`, `titreAdh`, `nomAdh`, `prenomAdh`, `telephoneAdh`, `adrrueAdh`, `codepostalAdh`, `villeAdh`, `emailAdh`, `loginAdh`, `motdepasseAdh`, `datePremiereAdh`, `dateLimiteAdh`) VALUES
(10, 'F', 'Leroux', 'Adeline', '0624897531', '15 rue Madelein Renaud', '72000', 'LE MANS', 'adeline.leroux@laposte.net', 'adeline', 'mdpadeline', '2012-09-03', '2014-09-02'),
(11, 'M', 'PARILLAUD', 'Maël', '02439876543', '5 rue de la Corderie', '72000', 'LE MANS', 'm.parillaud@yahoo.fr', 'maelp', 'mdpmaelp', '2012-11-12', '2013-11-12'),
(12, 'M', 'ELIAZ', 'Morgan', '0698765432', '5 allée des alouettes', '72000', 'LE MANS', 'morgan.eliaz@mma.fr', 'morgan ', 'morganmdp', '2012-10-08', '2013-10-07');

-- --------------------------------------------------------

--
-- Structure de la table `artiste`
--

CREATE TABLE IF NOT EXISTS `artiste` (
  `idArt` int(5) NOT NULL AUTO_INCREMENT,
  `nomArt` varchar(25) NOT NULL,
  `prenomArt` varchar(25) NOT NULL,
  `description` text,
  `expo` text,
  `siteArt` varchar(50) DEFAULT NULL,
  `imageRefArt` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`idArt`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Contenu de la table `artiste`
--

INSERT INTO `artiste` (`idArt`, `nomArt`, `prenomArt`, `description`, `expo`, `siteArt`, `imageRefArt`) VALUES
(4, 'Alizirine', '', '', 'Quelques expositions individuelles :\r\n\r\n2011 : Acte 1, Paris 15, France\r\n2011 : Maison des Glycines, Parigné l''Evêque, France\r\n2011 : France Bleu Maine, Le Mans, France\r\n2011 : Galerie Myrtille, La Flèche, France\r\n2010 : Corps, Expositions Passagères, Le Mans, France\r\n2009 : Peintures Flottantes, la Clé de Vie, le Mans, France\r\n2009 : Expositions Passagères, Le Mans, France\r\n2008 : Galery Caffreys, Ballina, Irlande\r\n2007 : Galery Caffreys, Ballina, Irlande\r\n', 'http://www.alizirine.com/', 'Alizirine.png'),
(5, 'Bonnot', 'Didier', 'Didier Bonnot utilise différents médias au sein d’une même toile, peinture à l’huile, photographie et matières réelles, qui se répondent dans un jeu incessant entre le réalisme et l’abstraction, et renvoient au rapport entre la réalité et la fiction. \r\nAu-delà de la représentation picturale, au-delà des mots ou de leur absence, c’est derrière la toile qu’il faut chercher la vérité, au plus profond de nous.\r\n\r\nSes œuvres font partie de collections privées tant en France qu’à l’étranger, en Belgique, Suisse, aux États unis, en Grèce, Hollande, Angleterre, Allemagne et Japon.\r\n', 'Quelques expositions : \r\n\r\nPittsburgh, (USA) - Europ’art Gallery \r\nLannion - Galerie Sell’ta \r\nLe Mans - Galerie Arts et couleurs\r\nVersailles - Galerie Vanaura\r\n\r\nDe 1990 à 2010 : \r\n\r\nNara, (Japon) - Musée des Beaux-Arts, \r\nCentre d’art de Naxos (Grèce) \r\nCourbevoie - Galerie municipale \r\nParis - expo Cén’art, Galerie Loft, Galerie Loevenbruck, Galerie Arts et Buffets \r\nCloyes sur/Loir - Galerie du moulin \r\nDeauville - Galerie de Tourgeville \r\nLa Plaine Saint-Denis - Galerie l’usine \r\nBruxelles, (Belgique) - Galerie de l’hôtel Hilton ', 'http://didierbonnot.chez.com/\n', 'DidierBonnot.png'),
(6, 'Grébert', 'Jean-François', 'Formation :\r\n\r\n1993 : Diplôme supérieur d’arts Plastiques (Ecole Nationale Supérieure des Beaux Arts de Paris  sur 5 ans)\r\n1984-1986 : Cours de dessin de modèles vivants, niveau supérieur (école Duperré)\r\n1987 : Diplôme de Dessinateur Maquettiste (Ecole Rue Madame)\r\n1985 : CAP Dessinateur d’exécution (Lycée Corvisart)\r\n', 'Parcours : \r\n\r\n2007 - 2010 : Dessinateur  d’ameublement, société Vogica, Le Mans\r\n2005 - 2006 : Stage de Restauration de Tableaux à l’ADAC, Paris\r\n1993 - 2006 : Réalisations d’œuvres sur commandes pour des particuliers \r\n2004 : La Géode 2004, Coupe d’Europe de Football: Participation à la décoration\r\n2003 : Réalisation du Site Internet présentant l’ensemble de mon travail de Plasticien\r\n2000 : Prix du public aux journées Music’Arts, Soisy sous Montmorency (95)\r\n2000 : Exposition Personnelle à la galerie des Arches, Paris 3ème\r\n2000 : Exposition à la Biennale internationale, Tinchebray (50)\r\n1996 : Exposition personnelle à la Galerie La Règle d’Or, Paris 14ème\r\n1996 : Mairie de Saint Ouen l’Aumône (95) réalisations graphiques\r\n', 'http://www.jfgrebert.com/\n', 'Jean-FrançoisGrebert.png'),
(7, 'Kim', 'Eve', 'Peintre et styliste coréenne, née à Séoul, Eve Kim   s’est installée à Paris en 2001 puis en Pays de Loire en 2010. Pour autant, elle ne renie pas son pays d’origine, au contraire. Elle en a conservé la passion de ainsi que le goût du minéral et du végétal. \r\n\r\nLa ligne de ses dessins, la technique, l''équilibre des couleurs, sont très importants dans la mesure où ils génèrent des idées nouvelles, des styles différents, ni abstraits, ni figuratifs.                                                       \r\nC’est une atmosphère coréenne, à la fois grave et drôle (mais sans être insouciante), que vous retrouverez dans ses œuvres, même si Paris, l’Afrique et l’Océanie sont également imagées ou imaginées.\r\n-La peinture d''Eve Kim se pare de couleurs éclatantes et de contrastes forts. \r\nElle couche sur la toile les idées qui lui viennent à l''esprit. Ainsi les sujets sont très divers mais font souvent référence à son pays natal, la Corée du Sud.\r\n', NULL, NULL, 'EveKim.jpg'),
(8, 'Duval', 'Patrick', 'C’est à cette intersection que je désire communiquer, montrer le fruit de 25 années de recherche pictural, extensions de prises de consciences.\r\nIl n’y a pas de mode d’emploi de la vie, qu’une voie intrinsèque à l’évolution, et cette évolution-expérimentation se structure à force de tâtonnements, d’intuitions, de créations de la réalité.\r\nLa force de création est toujours confrontée à celle de destruction, celle d’évolution à celle d’involution.\r\nSujet intriqué s''il en est aujourd’hui, où le renouveau nous semble si ténu et transparent au regard d’un monde soumis, corrompu.\r\nPour définir mon art j’ai cherché sa provenance : j’ai trouvé le lit des étoiles, l’univers, aucune science ne peut rendre sa véritable essence, aux travers de ces dernières tout juste peut on intuitivement percevoir ce qu’il nous raconte, comment il s’exprime, et enfin qu’en comprendre.\r\nL’art est au carrefour de cette perception, fruit de tout les arts et donc d’aucun, son universalité lui donne une suprématie totale, celle du créateur sur sa création et du service total envers la vie.\r\n', NULL, 'http://mandalaman.fr/\n', 'PatrickDuval.jpg'),
(9, 'Kaelle', '', 'J''ai commencé à peindre en 1997, \r\naprès une exposition vue dans le sud de la France, \r\nqui m''a révélé beaucoup de choses, \r\nun petit coup de foudre pour des toiles \r\ndont paradoxalement, \r\nj''ai oublié le nom de l''artiste. \r\nLes chimériques   \r\n... et les déjantées \r\n  Je me rappelle seulement que c''était une femme... \r\nEt elle peignait d''autres femmes... \r\nDe grandes toiles... \r\nDe fortes présences... \r\n ... des peaux plus sombres\r\nJ''ai peint près d''une centaine de visages...\r\n', NULL, 'http://kaelle.over-blog.com/\n', 'Kaelle.jpg'),
(10, 'Strutz', 'Isabelle', 'Interwiew LK Magazine : \r\nCette artiste est très "dix-huitième", et n''apprécie que les objets, photographies, tissus anciens, qu''elle conserve dans son atelier à Yvré l''Evêque... et chez elle, "tellement j''en ai". \r\nIsabelle Strutz commence à sortir de « sa coquille » et montre aujourd’hui le résultat de son travail depuis 30 ans. « Je me suis mise à la peinture en octobre dernier, Stéphane Richard (StepK) m’a donné un cours, et ça a été suffisant »… [mai 2011]\r\n', NULL, 'http://icheval.site.free.fr/vlesage/\n', 'IsabelleStrutz.jpg'),
(11, 'Lesage', 'Véronique', 'Véronique Lesage, artiste diplômée de l''École Supérieure Estienne de Paris Voue une passion pour le cheval depuis sa plus tendre enfance. Elle utilise des techniques picturales aussi diverses que l''aquarelle, l''huile l''encre, le pastel ou le fusain.\r\nLes œuvres de V. Lesage, qu''elles soient « calligraphiques », presque abstraites ou réalistes, ont toutes en commun, le mouvement. Artiste animalier reconnue par le monde du cheval, elle expose régulièrement dans des lieux prestigieux dédies à cet animal emblématique, tel les Haras nationaux, du Pin, du Lion d''Angers, des Bréviaires etc.\r\n', NULL, 'http://isabellestrutz.canalblog.com/\n', 'VeroniqueLesage.jpg');

-- --------------------------------------------------------

--
-- Structure de la table `detailreservation`
--

CREATE TABLE IF NOT EXISTS `detailreservation` (
  `numResa` int(11) NOT NULL,
  `idOeuvre` int(11) NOT NULL,
  PRIMARY KEY (`numResa`,`idOeuvre`),
  KEY `FKresa` (`numResa`),
  KEY `FKoeuvre` (`idOeuvre`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;

--
-- Contenu de la table `detailreservation`
--

INSERT INTO `detailreservation` (`numResa`, `idOeuvre`) VALUES
(1, 7),
(1, 8),
(3, 1),
(3, 11),
(4, 1),
(4, 3);

-- --------------------------------------------------------

--
-- Structure de la table `oeuvre`
--

CREATE TABLE IF NOT EXISTS `oeuvre` (
  `idOeuvre` int(11) NOT NULL AUTO_INCREMENT,
  `titreOeuv` varchar(80) COLLATE latin1_general_ci NOT NULL,
  `hauteur` decimal(5,2) NOT NULL,
  `largeur` decimal(5,2) NOT NULL,
  `codeTarifOeuv` int(11) NOT NULL,
  `prixOeuv` decimal(6,2) NOT NULL,
  `imgOeuv` varchar(50) COLLATE latin1_general_ci NOT NULL,
  `idArtiste` int(11) NOT NULL,
  PRIMARY KEY (`idOeuvre`),
  KEY `FKtarif` (`codeTarifOeuv`),
  KEY `FKartiste` (`idArtiste`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci AUTO_INCREMENT=18 ;

--
-- Contenu de la table `oeuvre`
--

INSERT INTO `oeuvre` (`idOeuvre`, `titreOeuv`, `hauteur`, `largeur`, `codeTarifOeuv`, `prixOeuv`, `imgOeuv`, `idArtiste`) VALUES
(1, 'La marche du peuple élu', '114.00', '89.00', 2, '450.00', 'Alizirine1.jpg', 4),
(2, 'Le bruit de ton silence', '81.00', '65.00', 3, '850.00', 'Bonnot1.jpg', 5),
(3, 'Nostalgie 5', '56.00', '46.00', 1, '650.00', 'Bonnot2.jpg', 5),
(4, 'Village du désert', '74.00', '54.00', 3, '800.00', 'Grebert1.jpg', 6),
(5, 'Castilla', '40.00', '80.00', 2, '280.00', 'Kaelle1.jpg', 9),
(6, 'Le boudeur', '81.00', '62.00', 2, '380.00', 'Strutz1.jpg', 10),
(7, 'Femme au chapeau', '60.00', '50.00', 2, '500.00', 'Kim1.jpg', 7),
(8, 'Femme', '60.00', '50.00', 2, '500.00', 'Kim2.jpg', 7),
(9, 'L''éléphant', '0.00', '0.00', 2, '350.00', 'Alizirine2.jpg', 4),
(10, 'Rochers dans la brume', '80.00', '65.00', 2, '1000.00', 'Grebert2.jpg', 6),
(11, 'la grande roue', '100.00', '100.00', 3, '3000.00', 'Duval1.jpg', 8),
(12, 'Le gars perdu', '103.00', '63.00', 3, '400.00', 'Strutz2.jpg', 10),
(13, 'Mémoires et absences', '80.00', '80.00', 3, '1350.00', 'Bonnot3.jpg', 5),
(14, 'Brodé d''or et de bleu', '73.00', '53.00', 3, '380.00', 'Lesage1.jpg', 11),
(15, 'L''élégante aux bijoux', '73.00', '55.00', 3, '380.00', 'Lesage2.jpg', 11),
(16, 'Y a de la joie', '75.00', '55.00', 3, '380.00', 'Lesage3.jpg', 11),
(17, 'Fougueux', '73.00', '92.00', 3, '380.00', 'Lesage4.jpg', 11);

-- --------------------------------------------------------

--
-- Structure de la table `reservation`
--

CREATE TABLE IF NOT EXISTS `reservation` (
  `numResa` int(11) NOT NULL AUTO_INCREMENT,
  `dateDebut` date NOT NULL,
  `nbreMois` tinyint(4) NOT NULL,
  `dateFin` date DEFAULT NULL,
  `idAdhResa` int(11) NOT NULL,
  PRIMARY KEY (`numResa`),
  KEY `FKadherent` (`idAdhResa`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci AUTO_INCREMENT=10 ;

--
-- Contenu de la table `reservation`
--

INSERT INTO `reservation` (`numResa`, `dateDebut`, `nbreMois`, `dateFin`, `idAdhResa`) VALUES
(1, '2017-12-19', 2, '2018-02-19', 10),
(3, '2017-12-31', 1, '2018-01-31', 10),
(4, '2018-01-15', 2, '2018-03-15', 12);

-- --------------------------------------------------------

--
-- Structure de la table `tarif`
--

CREATE TABLE IF NOT EXISTS `tarif` (
  `codeTarif` int(11) NOT NULL,
  `typeTarif` varchar(25) COLLATE latin1_general_ci NOT NULL,
  `prixLoc` decimal(5,2) NOT NULL,
  PRIMARY KEY (`codeTarif`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;

--
-- Contenu de la table `tarif`
--

INSERT INTO `tarif` (`codeTarif`, `typeTarif`, `prixLoc`) VALUES
(1, 'petit format', '5.00'),
(2, 'format moyen', '10.00'),
(3, 'grand format', '15.00'),
(4, 'oeuvre  particulière', '30.00');

--
-- Contraintes pour les tables exportées
--

--
-- Contraintes pour la table `detailreservation`
--
ALTER TABLE `detailreservation`
  ADD CONSTRAINT `detailreservation_ibfk_2` FOREIGN KEY (`idOeuvre`) REFERENCES `oeuvre` (`idOeuvre`),
  ADD CONSTRAINT `detailreservation_ibfk_1` FOREIGN KEY (`numResa`) REFERENCES `reservation` (`numResa`);

--
-- Contraintes pour la table `oeuvre`
--
ALTER TABLE `oeuvre`
  ADD CONSTRAINT `oeuvre_ibfk_2` FOREIGN KEY (`idArtiste`) REFERENCES `artiste` (`IdArt`),
  ADD CONSTRAINT `oeuvre_ibfk_1` FOREIGN KEY (`codeTarifOeuv`) REFERENCES `tarif` (`codeTarif`);

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
