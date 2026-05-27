import 'package:flutter/material.dart';

// --- ESTILOS DE TEXTO COHERENTES ---
const _appBarTitleStyle = TextStyle(
  color: Colors.white,
  fontSize: 20,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.w500,
  letterSpacing: 1.6,
);

const _placeTitleStyle = TextStyle(
  color: Colors.white,
  fontSize: 22,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.bold,
  letterSpacing: 0.8,
);

const _subTitleStyle = TextStyle(
  color: Color(0xFFFF4D4D), // Rojo espectral para subtítulos
  fontSize: 15,
  fontWeight: FontWeight.w600,
  letterSpacing: 0.8,
  fontFamily: 'SF Pro Rounded',
);

class GranActividadScreen extends StatefulWidget {
  // Recibe los datos dinámicamente desde Exploración. Si no se pasan, usa el Manicomio por defecto.
  final Map<String, dynamic>? lugarData;

  const GranActividadScreen({super.key, this.lugarData});

  @override
  State<GranActividadScreen> createState() => _GranActividadScreenState();
}

class _GranActividadScreenState extends State<GranActividadScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<String> _imagenesUrls = [
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSpMgmOTccq_Ju4iP1XgT74282ptSI1ApsSbw&s', 
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRS205XBfkl4ECu6fEGttOgGCKFcJGoO1QIOA&s', 
    'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBxMTEhUTExMWFhUXGBgYGRgXGBgaGhUaHRcYGBoYGBgYHSggGholGxcYITEhJSkrLi4uGh8zODMtNygtLisBCgoKDg0OGhAQGislHx0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLSstLS0tLS0tLS0tLS0tLS0tLS0tLf/AABEIALcBEwMBIgACEQEDEQH/xAAbAAACAwEBAQAAAAAAAAAAAAAEBQIDBgABB//EAD8QAAECAwYDBQYEBgEEAwAAAAECEQADIQQFEjFBUWFxgRMikaHwBjJCscHRI1Lh8RRicoKSorIWM0PCY3Pi/8QAGAEBAQEBAQAAAAAAAAAAAAAAAQIAAwT/xAAgEQEBAQADAQEAAgMAAAAAAAAAARECEiExQVFxAxNh/9oADAMBAAIRAxEAPwD4uImBHgETAiWepEWBMeJTFqUxIeoTFqUR4lMXIETWclEWpRHqBF0vPKJZZcSsNolkv7zUFdRTxjcWuzJmh8CVBsaStKQVJ0Id+tP0w1kW02Wdpif+QMfQClKcOTZlOFRrV1BmpukHVxrHTjUc2cn3GgqrTP3cQFK1fEMuAyhJfl3CSSAS7OygH/1aNhPtpcYCg5HQgOluXLU05wl9p5IYFj3kKBJ+Ih2I4dIfo0is9jUpwkAsHqQKM+ZpHs27lAOZawN8OIeI+0M7ikY1KRulFdu6Nufg8Nps2ZLZkuWQWS9XBAzcuWYjKmecc/F+/WOwAZL828lRPGobH1wjY2yWmYgkJD4F0UkOCkd5iquIdPocrYLMl5aS4CixI/qUHD8G8I1nmtqn+I3SR5x6mak6+NIfWv2eCQVpmDCBkpsRqa0NdMhrtCK32Uy14FM5D90uG50jXi2vSkaRZLRAt3y6mGqExz5eeFOWkx7hqzUbPjs0FSJdIkqVE6xXaEFoVEEnOHtsQwhT2cVxrBjKjzs4IxDhECt8qmLYOCMRHD19ImpERMoggsfvBKJMxVAgxQUylKGRptFc51Z1hnKuS0H4COYI82i9HsvOOZA5qDeReHGIFS/WUQU28GWa7iuZ2YzcjwfNzwMNpXssskJxJcv7r5DVikasM9YW1mi3GK1K4RrP+m5YUElalF9AzDUuSdNP1jy23ZZ5QLpKiEkgKVmz/lb0RuHqRu0ZEvHsetHsZT1IixKY5KYtSmAJITFqUR6hMXpTE0PEIi1MqJy0wQlESVSZcWJTFoREwmBghkkqYZvT9zDD+PtY+NR/wVpvXeOuckWpOtRQ6uGz6xsLxClhjLSTQOw7o5FNC0MTWMTetoT8NHBLoLHPbdzA9vvVU1gtKaAjXWmsaWdZJZCQZABJYkM4TuC4L9ICvGxy8PdQtKnGq6eZeFP9wquO0ISpWNgCkAVIrQacHjS2i0y1qCsQVi7Md1WRxqckPShFeMZiyyQpSAtw6C/uu4Ur81HygyZd0pie1FNCkbdDwgUeWqzEOtOVHYuKobEHFKmvADaMvYFDFIrkpq5D8RX3gyZdYSWE1GT6hx/kdoX2WzKXhYB1YmBJ0OTtzjfg/WxnzsKCCU1SkJBByJJ7p0IApuIyvtHLa0DKqMVDSpGXlEjdc0OADRslJ+LLNQzeBbYgiZhmBWNvid2bfJqeUVvnxoou4PihjK6+uUCXQn3un1htLkcI4cvq11nI9AiL1gbjxETssgsIPTZXESxHeSe6eUKkyqQ6vizgJNAIWdn3SeHGNGCXXdhnLSgUfFXkkq+w6w/svso5IxgF213GldIB9nrTLlqxLVhYLahJchGHQ0dJh7K9opCVEjEpx+XVqHMR6eOZ6i2ld/XGmzKlMsqKlEVGQDV51hldiwiShJp7h4VwE8y5hT7QXwJ8xBCVAJCsxqRmwfhBM28EOClEylAyTlhY0LbA02hmaPw5FqS6yD3UpBJGmbl8siICNt/DUfyhy7bYjx0I/uEDKtjpUEyJveIFQGow3zofEwFe9vmdmsdkpKSMJJIoVEPQb93hFaMC+y8h1KUTkC5/qIr/AKrHWHwlkJKzi0IGuFzhDb1JaM1YbNaAnuKQlKgDUpDirZh9T4xZMlWkuTaEjOuI6cUiCXw36dFkhyCVEVbf4UO9aa8SYSX8cMkkhlTFAFiWIAegOlGc5xSq7ZqqG0klwGeYa/LrAV6XX2SAsrJJUzFJSciSal9B4xTT6UtHkcxjol0EoRBCERCVUwXLTGoeS0QSiXHstEFS5cTWUplwQhMT7KJCXEskgRLBEpaIsMDKrIMM+Wcu8n/l+0fR5lmSlKndgBXcknOnvafuBHzS0LYg7H5MY33bnN6Hzp9K+hDxFC2yzJSA5zYkOKd4OByBPmYHvC7gJSyXdKgOFFB/Ijzi5agp3qB+3jFNomEy1pcsXJFfHxEXsSyshLTZb/8AyD/Y/eG0wjDUO71pnARbtUH+ZYH+p+sO1yk9mCae8fGJMCrlAq90NllrQ145wjkSnWgMHxTANNHEag4Q2neDdafWEiSntEbYlvT+UkwZ42+jrTZClAW1FYX5UI+fmdoWe0CB21A4MvE5zqkmNBOtAVLwAgpz8Q3WtNg8Kb9s6UrIPvJlEDkBnDPhv0kuSXU9PrGkRZ8oT3AiqjxH1jWykBhHG/TVdms7Dj+0HBLJ4xRLNfH5xO0mGRrWfv5PdHP6iFcxPcVy+ohlfS6I9esoWrV+Gvmkf8vtE562iLrQlMqYpQqFSwH/AKMSmoW94dWi6y2gBYABORDEa56cTWBrD3wuWxACnBo6lME4QOSD58ILstgDpKSK7kgAOEkUGYo/WPVJ452oXgcc+Wj8pfMlwVpVr/KDERNLkl1B8yS9U56DcGPUSHtJSKlm1oQhYLitRjEEru5YxsBRy/f/ACsR7nGNmnVFmwsFlKikd7XxcZZmm0Lb4UwlpYuTiPEhJUzHiRDVV0qSoDu51H4mQq9UVq2UKrTLBtCQC+ECpBrXFr/KmNZ4JfT0ylykYElNEJckJdmAcK3YBOQ3gCTeWMspRoRhSNahzQijCjGhziNrtamq6i7M5GIqUEBLsab5jOA5eKYtYYAhTEDgyiSSzCuQA+sNrZ+mVqmGrKXiIYMtRrqf6X3f5CMz7Sk40oKiSA5cksScqktRI8Yamaxw5h0uTmw/M2lemxzhDeS8U1auLdE90N0SPGDfDPpcY6JFMewaswkogyWiM2Fnc+JiaSdz4xXUWtVLlwSiXGPETZoeiezZAJ1UPER6J0oZzEf5D7xj6RIGN/rg7Ngm2SR/5Ef5CIzLyk/nHR/tGTBiIXB/qjd60VqvCWoMFOeR2OpEbRM/FLQRSif+Ofzj5dKU1Y+h3UQZSDX8oFMwSIjnxnFUuipym5cNqt5/KILSCFOAdv35x6hAIKiaAUr723KkETLCyAQ6i+QSa0ctwf5xGw4y84ELBFGWpuRSn7Q8XPV2ITulndVMvvCG8VHEWzxpoNAUEsOsNZQUUhnfCX8Ew6mJkqKfe40elX3hPMs/eSH+NWmmA6ZaQ6kJOHPMHpUftChUohSa1xqy/wDrMP4TJNlV4F355jPf5RC/04phUTXszT+2sEsSA+eR46O5LlyBA17peasv/wCMjnRnfw8Y0+Vqw1imKGI4iG4kbwzkz1uPxF/5K+8LLvDv0+sNLKgPHfHn5X0Sm0zACQtdH+I/eAzeU0j/ALswf3r++8EJJ72w84FtKvlFcZHLnyoS1W6aWeYs81GPbHNWpSU41EFQDYixYbdYEtk4kgaAMBTma61Jzg25x+JLOxKvACJsnrtx3I0tns4SlCn/AO6pSifygTFMR49Hhnds7CrsxUlJOTVKkpz2PhSI3SlMyVKRqmWHUzjvFRD/AD1yG8E3ZYGnTCpxhwJSSCyRU905aJPMnry11v0mQCZsw5EYgcNGNEuOZlHxi22gpnJlk4gtIWE17jsS3TEegj272PaEtmlR/wBpppyX5Qvs08zLT2uFRCdE1cBJSKk/PeNxvg5Hf8JhK1pWoBwRUVUyXB2qoefKEdnlLM5bOogkE690BFOPeU3oRoJSp+GgQgAkue8SpnUpk0pXUtUNlCr2dWe2UD8Qd/5gSSPFY8ILVQPagFTEpFAgKmKfRhgSG3bGa7PF9hshTKxKVhCw6nz7ygtgCa7PoC9dJhCZpmlh+JMElBagQgd5j0nHWDp6glSUrQD7x4VKRQB2UyXbPjttVhJLnYQpQ+FKlOdSxbLN+6KxkJs8gkBmy9eEbP2jUEyi4ZalBwG91IKswS9cPURhVxXH0RMLUa0846ICdwjocU8QItQmIJi5EdJHO16lETj0xfYpONYSdfs8YBlJeCbPZEsSpWlNK+vnGitF3ywkJCRRuZ6wivShwgEAbwdjgFIiwJA5xSpOorEsJhiauSqrRurgnA2auYP/ACljL+4GMDJTG39mbRLTLONQAoKtyccRhEc/8nxXEwTaCaB689OfGC5eJSWOmT1zzZqPSKpF52fFQg08qkmueY8IhOv+WCWA9ADTkPOOOVfhReCmWqmSk/8AsIf3VIK0O7d0eZbplGWtl6IKgQk1UHdtCdOfziw+0U0FhhSmtRTJ2isErW2KxJThKyaiu2T/AE8oQpSBNQ+XarP9pSAC+zkwmtN7TT3u0OEhgQWq1CNTAE+3KNSSSUhJfXXeGcBeTfT7fKQ5DZDVyC3TUCEV62gLnlYIqgpbV8PrWMv/ABai9f1FfuY8/ilAvirnn5xU4YO1v4qsJoekFyZ7EDfyzilMwcegbzMRlOTSnnHS8pIif4+3IQq0s5ORyEddtoxTKpBThdlBxAE/UkkxfcnvLOyR9Y4crbNd5w4z40EtCFP+HLNcgkMOFGhpdtjkk/8AZSCxqHGraK4QkuwM7itdACzhsuR8YepIS4OgH3+sc+136LAF8XlMkTAiSCE4QTnm524AQRdN7T5gIxS0BT++uvgRGTv60Yp6zyHgB9YZ2YfghWrD08duXkRGk/hUy0qAmSlFTA95TsAA1GpTUxKzXeoOUpGIkP2SjkSx7uJTAO+WlIy1lmdpTC2fI/rFlollLM7/AKt9Ijths/ltLfM7NBSspBbA+JIcMWBAJemvA7xl7VaxKloWljMBm0Zx3g4J3YJB6NAF72gBCEksS6jtoBy1hGtTkZePU58hFzj+iWtpdMlCJqAogFEqqi5xLWXUSRr3T/kYdLkS1u0wEUAILHVqJADgsRy8fm38WXopQydlEPTgYiq2L/OTzL/OHqdOvbGYygijgNSgcl36hKT1jOCRV1ZNSh6PFhmqWpIUXrk32EEWiXSH4S1SA/2BMdEzKG5846HT6qTFyDA6TEwqLlTyglJg26k4pqQNKk8PRaFmOJyJ5QoKBqPTQ3EY3FotIlIxLyGor+sAW8CfI7QMktiD5tqDAF5p7SWlZSrIYSxatRU0aAJSphRgBJGwGfDeIz1X2KUh4tQiDJF0zTkg9afNosnWRUqiktxJA83rFanAgkmCSgADvrbNk6E5+cDqtVWGEk7Or1WCZdgnqyHUsG8XMTeUV15KkEAukKfckxy1rGZw8yx84MlXMsllTUjfC6vKj+EXG65aMQxrVTIJbRW7OIntD1Jpkxqu/Kn0AjlusgpSS4FEg8tqw+F2JZhK7386kh9zR/TwULKpAp2aRnqAaDUvw0ibyV1hFKu2crOWBtjIDDbC/wBIsXdSw2KYgcHanEqaH1gkoUHM4JV7uFwSHHwsM8KthnEzdwAP4dR8RCZb5lyVDarjjBa36QG7ELYhRfXCla0/5ZDxhpJumXohtGUpKX6DETlwhlZ1qSCBOAfRCcZ01LA0Iidjs6Sp1BZrmtTOTpglsDXcxPdsKrddCCk4DLSoblX1U/8ArCWxSQxJrUihpRg9M3JEa+9bT+GWAZIJASAGOjMN2jFSCUnCHYjUOxdqPzh7bxPDjl0PeCAGbI19cMvGI3Xko8W8o9XKK6kkvlluWz60G0ViQUB0uda8n0qKVaK/FYfS5qncEZDMPqeUET7YrXD5/f7wjlTiBXFpsaltDU+PyiidbVKcCujjKI6jqHnzMSlE6k/PhGosqgZOEFJLAZ5ZZjSMuAHqI0kuYGGXAnLItFc7qbxwVd0jCWLUHzJ+wiy9SAeTQGwUSSSDQUJGQdm6xTbm49VKPzMc89bCu85zr5D6mA0BzzYQ4tVyKxHvpfrpTaA5l3TEDGU93NwX3A4isejfEzEE2UqSqYNK5UIxBOehqPAwKowSqd+GlGTVOx2+aoFVGlZKyTUpU6toKVaJZ1+kC2OzY1M7AAklnYDhrDCbYpZQEoX3v55aXd/zJciNZCH7u/rwjoVql1NI6Dot6mLZSH9fOPOxUeHrhFsuSVBtvWsOjEuzTm/gPqSG8ItSUPoeDlX/ABaLLNYhrUccn0+ZhrImpRkB0DQa2QLKTMUAEy1MMgQAByxuYeXIJiArFhDsxcKI3BJyz+cL7RbSlqZj08VSbzIU+edBr1yjRN3GqsNlBU6lKPVn8A8MfaazIElOFKWxVcA5hwXIf4RGTs9+qGSHOz/YGCbTbLVOHePZpGj4R1d1ROXRgW1oLBjhbVKQH4OoN5QvF4lL4iFDQ4vI7wcqxIpjUV1yBJHVROXJoW26+0lOBMoYdjl4D7xvqoZ2Ptl1Shh1PhUAaQWuxzgPeQh9ykD5qP7xjrJeK5dAo4dh984dSZ4NXd8ia+cHKYrDZVlRidU5SiNEA1Lk5kgHPaLEolUCZWLiskmm4BCT+sVSVhuJi+WpiKUOQ9eqRx2sukheGhwAMGQAkeTbCL5VkDkknTPM0I+sAzrQE5l238YFn3+hJocR4ffSCS0tIiSgAUOR+QT9IWX3bgnBhoy8RJIADGmtanLhCm0X4tSWQQdTQhjzP6QtTIVMdSqnifTR0nHrfR9Mrzvd8UtIcNhKtPeLtkevzhZIJJxYqANQcQcny06RbZrCSksl/wC7y4RdIsqy+BgMiOW3HjlG1WYDEwjCMOJiCWGxUeFaxbKMsuCFJJAAcFj3SnU8YvTLGIqUk7d0g4Wz+sEqtAHwFuJZ/AGEdi7s0sxIO+GvDP1nFHYJw8eEXTpDl8I3frAc2zl6GGHVc1A0zjxFpV8QBHL7ZxemQesR7E7Rma24JFmEqXi95YJrkkuwAdg/9TmvKH0pciWtKFpSB3aqlpHvYmHdA/IanVs9MNYFzEqKEjE490h0qyzH10hlarcnsylaGb4SXKSPyq94VAoQRxo0TXNs1rlTgQiVjB2SkN/kqnSFtpso7NTWbvJy7qatoUoJd+MZOXfwFUBaWABWAMwM1IKiFE7ukw0sftesN30KHHEg+BC0+CoqBSmQq0FSVylJBqcahiQQw/DSEYgKZMxc1hfavZSaC0shb7UI4HQdSIf2r2sk5TUpU4fukHzehgWye0spShRZAoNSlz+amENxh7VmZs9hmS1KStCgSMLEZ60PQVG/GOmSOzClU7gDZ1JIAfqfIxupd4SlY6YgmhVgGRA+EVzLOAx0hPfV3JnyldhRjiwg0JAIZmdJq7H8sV29E+vn5josMk7Hwjot0GpO7AcYsRMSMjnsM+ppHqbGx7ykp8z66xb2cnLvL8h9IhtVrncPE18vvF8izzVe6k+Deai8WyZ2H3EJT0BPN4Il4lDvKJ6/SBlaLtb31pB4d5UEJs0pPwqWeJYeUXyJSYICEsRvBqVUkKyACR/KG/WLF2XdT6x7LmBIFfWUezJ3y+USyVpkBMsnbXpGENcgTG0vS1JEkh8wQPCpjGrtRIYU+sXwVEVSCPeIT84usVqKCwqNvttAeEmLJYY1i/7LQ2O9hqkkDR+f6ecU3nfkx2QyQ2bV13ygCTnzESmyCohhp9TBeHGTXOW9sCrtC1e8onnEpdYYWa6irL9ovs91jEynzZhQwd5HSzU5UkkFgksBw3rxMMrHZvw6y0knjU9dPGD1XbLCWALs9AX6kwZIu2X2ZcqA1zrThQxy5W26OPkwmu+TQvLcVDv/AK1i27rOStQ7Pga5A6Vzg+7rNLBPeL11YEb015xQgISui1N+bIk8/rHO2r8rrNZuzmVlcg+XF8jDGRYFWiaxlhtVVdtyR5AxVLuszVukkhw5zwjPPU7DONXLTKkSyoE0ZyqpO3d019CGNcLLfcEmVLKiSGB2c6swdz1A1jFT5RNTLYaEfoWg++77E9XeUpnoBUJHLV29UEEez9qkJfFNJemE4gBxIY16GOkcr/wnl2d8mJ2pHfw3eAY14U5P9I18+6UqUFoSAGenuq/xoB0DuIGtC1S5akEABKQ2+dOdYa3rHTLcuWoFCsJauTGuoI9PHTbaVt/41ZKUge8Dm6T94EtYdZ4N9/rEKxfT+E9jSxJSkAS5qFh6pUjvA0fCKHXOrRTJacSDLCQ9ThJUaUYuBzdzC8L4QRZrcuX7iynhp4FxE3jYrtpoJf8ACpK04SAHJqlWbAOynJ2pnHg9sd0K/wBT9B8oSX5e8yaAlZBY6CpLZnx8zCgGNOGz05rUn2mAWpaO0GIvhOAh9w7tAf8A1BMUolIAUojvZMw2SwO9YRQxutABKlJxBmbnr5RXWQYgsEkmtax0WBatPImOjLxffcppqlgUUXPAkBXmFDq8V2SLZ87tJswUZaiE8xRH2/uMCSiWdqa8IyYaJIEWpncIVidFaraBrGxjhFpMd/HDU6tCCZeB084jZSVFsyYZw3618h4bwSxZ2FXOvnAc29FEd0V4+uUDzZRZQyI+Yq0V2M4ScQzGuWUPLjIOF1GbOWv3i/rLhEUyoNkygKtXygyzSku626B2iOzphbLkCJyrJiLDz/WHcqWhZw14E58mg2dZpaU7HTU8KDSI7EksV2qKmBBpl9ng60WMgCmVC4ZuRhhYbuBAWSdCAl6dY8tFkKp2ELCia94u3CmvARN5WmSavu2xTEJIOHI4QrfmP1iNlE4zHKQ4oXYAcHz8Hi602SYiVhTMNKnLwBzHjAl02OZReLCk1OuLo/6xLf8ARl7TZrgYRhejVf8AXg0Gm1zRL9wO2X/5/WE1uE8LALly6cLgeANDz8YNm9tgZxi4VPjk8bRjy6bYs/C+5bD026Q5uq6VTF9pMlhKdE/Euor+v7wruYzpSnXLdLu6nYHWm/hxjQzrbaSSfw0pZytyAmlG4AVajvAc9Np1olyw4SAAGUdENqpQ8GP7Y28rdNtiimWAJaa7A7PqVHJolabbNmhMmTROLM+8s6rIy4gHKCrtnyrN+Eoupz3udS40hRb+MpabCpJIWkpI0ZooEkjKNFedoNqm4ZQoKAHwf6xyPZ5RDhQFcIfUihI/lxUEVqQ9231NlsDUDLcDYEVEHX1PQuWCnFiWapNdDr1EdK9n5oV/230NQx6wLfkvsjL3CFLI0DuGfX3YdtDJzFuoniYk3GIyZbmJTJYJ29aR31z/AFUtLZxAJpXaL1I0iFoDIPQQglmqrHgjwlyY9AjO/wCJph3JsxTLSpQcKGIV3y8hCmx2crWlAzUQOTln6RpLUdsgGGfujIeETUln8IpVQmh4R7GruqUkSkAirE+JJ+sdE9m1hpattYnbpisQWCQFu7H4viHVwr+6BbIvQ9IYKGNJRrmP6g/zDjmRFmlc5RepiuLpgcAxAIirMMqDRdZSQoMWL5x7KklWQeCJViLgFQBJGVWr4ROwnVnSlAZRcl3PzbaB0pSjEFDw1+nXjBsixMQVVzz3zy018I8NixzFFChho52PoRyt1uMxGwyO1PLQZniYJtVnlpGEEYwdK+JgmTdKUpLE4iM3Yft6eB7Jda11IwjOu3AZxC5Rtku0Auquo/LFH8EFzCELDZ55Vbr6eJXrZly0AY1GXltXpmPKK7BYZjpVVLVcjTWnqkDT+dMTd7SyErO5JLA8GgOzWLEkF8Kc315hsoCvWbNCiFqpmAKJI0I3g+7ZU5KSQmjOyqV4QN+Kr4RMcVKkk04HYgZnjF93SJqAe8EuCwIf1yhfaVrWe89MhkE8hDWQJxQ2FyNeH5iM6QNb5hYJU5U1jiK9C9eh2jb3bdc4SwtbPV8I754Amg4sH2hPdqTLmBRLr45DcEfSNTab2KEpUUEKVQOKDp5h2jSw2XxOQwTUDLm/P7xhr6vAzZplSCRLf3UmhOp5R7fntAucoy0EsaFs1HYtn0hr7N3ciWHmNiOtaDg4jRuXhfKmLszJmBlKYY8Xup24QZZLQie6FYSge7+clhnw16wfeFnE8FOgVVTZindB3z8YSXncfZJxy1MRnWvACKcnWi65qJh7JfvPzA5wVP7fGgTEYJYIZqucgXGusI5F4TUKxLcj03zhvYb67VaQr3Q/o7xmbCTbkqGFJJPOlGqWyDxjr8m47QaUSkDTJvuTDeXectFnM1OoJqAHzASzua/eMpY7yC0973wMJO9XcxruCl97FEsLUlOwYa1A6QDItqF5FjsqjmlB60iN/wAw4QN1Enp+pEIiY9HGeJnGWNK1YEvKYwSBx+UB2e3KCTqzM9Wzf6RbbHLE0JHA8/pCOuUC0eR6THAwrPvZOwlc1xRgWPEgjTg8OZ0ggsRrqGIqzH7wF7M27s0YkyVrMs41VShI0SCpR1IOQMMbJLXagqZPV2SEpV3JYAIGIgvMLkhtmeJ5SJmzdJp95LSogWhKQKBJSl0jQVrQR0L5lqAJEtKQgUGJCSSNySKk59Y6DYovk2ckjSGEiWxHMRQgkN60i2WSpaf6h84prV152MJmzACMKicLfmdsHMKpyIicy7kggNkADxVrwo7dIskk9rNmLLIRMWRRwpZUR5t6aIG2kUSluJ+2kRbVSeJWmyhJASMwKCr1P6RdZ7tUo1OFtBX9BErqm1VjVoC5OVa584vm3oATgBVluB9zpEn0unTFksol3ZuPIQwsEmbKCphSGbI0OYYtwr5xddi8eJTJxOXLdaRdaLylocDvny+w84m38Ol0+2LX75psKAdPvDeyW5UqUMSCQ7Jfyzy5xG5bPLKAtKXVufhI2/YnKDbxnS8BTMNTkBnwIH3gt/GLrbb1qZQLMQQNHHz6wxN7y+zCi+Ij3QNeeTcamPLqupBSFFWMGoGnUamC7zu9BRUhOHLfl+0AtnwhN4qUsLIDB2DP5mr8YdC8JYSFE4iahIz8NOZjyw3MgpC1EEHQH5/aLb0u0FHdASQKaA8CNvXPYNhfZJpmTsSkgB9NOPExuk2ZFnl41UGYAqpXFvqYxVxSlgpWqidMiSNxtzzjcJs6Jqfw/hDO5IPAPmeMT6rJrOWK2yxaS6M6pc0Rz612jz2mvlLGWggvRSv/AFG5hb7WTJUvuSveObaQquqSMSFTVZEYUkgkh9lHI7xuOr5SHfs7c4Q05QZ3KUnMDd94YTlBZKZeXxEacuMCWi8e0dCDgVx/LwIodIjYprOgUPzJ1/eKxyt03s9opgwlPM1pxEATrUjEPiSnwJr5CA7wK1LShJOI15DXjpDRElIoUh2zIz6xgV2lYKSyQE7AZVZxwyhXOWlEgqAAILuFA7UIahIy5Q8vGQlmSWdydQwGvDLwjI+0uFCsKWxKZSyDnRkgDQNVuIh4z0ibztBTKRKemNdNxQppyPnCNailTjesESbSFe9UsnowAp4R5apJzFR601i5/DBLZOxrY6pd+NSYW4atBx7pycbajlA9rAJxDIx0jRAJrh41i5cDyosUqKTyeKMWSEEkAZksOtIrQmHvs/dvazUpBTjLkAu1A9aGJtwYa3hMCJKJUsVUcSuIAwIT4B2/mELrzndlLVLQskTCAf7WxdAqg44ojbpcwTcKVYTiGfwscRPIMSeDwot1oxqcUSAEpB0SMn4nM8SYPxsUFUdFJVHkPU4OY0i+xD8RA/nS/wDkI6OhBhe6CkYB+YrI0dSjv6rELNYC/ePQemjo6OU+LGW2Qnsu6GDiu+nPXWF9lsil1DACj7chHR0YmdrsARKOEl6PXMO3zIMLZdnUpQSA5OQyjo6MJTXsJkiUSFZkFQGnI86eECSEFTnXfeOjolXG+HN1zpkmSpeEFLhiTq7OwzD8oEmW1cwlazl5cAI6Ogohhdd7BD4gSnPiC2nP1rAF8XwqazUQfh35nWOjolc4zU7ktuH8NXuqy4HbkdoeSr8UhJQjI5HbltHR0b8TynpDbMKlhSnUsqCWyxGhZ9KHPbyHvy7plFEjEKpCaJTk4D1J4nOOjoufE2grJeZ95Xws7ahwH9fttbpmylyipAdtxXPJyKR5HQ8o1DWG8E4jMFQssKMQ0Hm2PSrEs2pzD8MjHR0QC8KzWDnQO+Q2bImtYxFunlalKVmT6aOjorgwM0yguRazkfGOjo6lbNSFcDvpAE9DPHsdGjA8USBjo6LZJCo0HsdNCbWgksAlb50GEvzpHR0Ry+Civa60gKUU5zaP/KDU8y6RyCt4zCZBUlwI6Og4sOk3RMwh5fmn7x0dHRYf/9k=', // Reemplazada URL rota base64 por una limpia de respaldo
    'data:image/jpeg;base64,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', // Reemplazada URL rota base64 por una limpia de respaldo
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Mapeo seguro de la información que viene de la pantalla anterior
    final String titulo = widget.lugarData?['title'] ?? "MANICOMIO ABANDONADO";
    final String distancia = widget.lugarData?['distance'] ?? "4.5 KM";
    final String alerta = widget.lugarData?['activityLevel'] ?? "ALTA";
    final String reporte = widget.lugarData?['description'] ?? "Reporte de voces y sombras";
    final Color badgeColor = widget.lugarData?['badgeColor'] ?? const Color(0xFFFF1414);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 70,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xB21C0102), Colors.black],
            ),
          ),
        ),
        title: const Text(
          'Gran actividad',
          style: _appBarTitleStyle,
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360), // Mantiene la simetría central de Señales
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 10),
                  
                  // --- CONTENEDOR DE IMÁGENES (PAGE VIEW) ---
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Container(
                      height: 230,
                      decoration: BoxDecoration(
                        color: const Color(0xFF111111),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: Colors.red.withOpacity(0.15), width: 1),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.6),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(23),
                        child: PageView.builder(
                          controller: _pageController,
                          itemCount: _imagenesUrls.length,
                          onPageChanged: (int index) {
                            setState(() {
                              _currentIndex = index;
                            });
                          },
                          itemBuilder: (context, index) {
                            return Image.network(
                              _imagenesUrls[index],
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Positioned.fill(
                                      child: CustomPaint(
                                        painter: DiagonalCrossPainter(),
                                      ),
                                    ),
                                    const Padding(
                                      padding: EdgeInsets.all(24.0),
                                      child: Text(
                                        "Señal interrumpida.\nNo se pudo decodificar el archivo visual.",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Colors.white38,
                                          fontSize: 12,
                                          fontFamily: 'SF Pro Rounded',
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return const Center(
                                  child: CircularProgressIndicator(
                                    color: Color(0xFFFF1414),
                                    strokeWidth: 2,
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  // --- INDICADORES DE PÁGINA (PUNTOS) ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_imagenesUrls.length, (index) {
                      return GestureDetector(
                        onTap: () {
                          _pageController.animateToPage(
                            index,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: _currentIndex == index ? 18 : 6,
                          height: 6,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(3),
                            color: _currentIndex == index ? const Color(0xFFFF1414) : Colors.white24,
                          ),
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 24),

                  // --- TARJETA DE DETALLES CON DEGRADADO INTENSO ---
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFF1A0203), // Carmesí profundo ultra oscuro
                            Color(0xFF121212), // Carbón puro
                          ],
                        ),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: Colors.red.withOpacity(0.2), width: 1),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.5),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          )
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Botón de Comentarios Superior
                          InkWell(
                            onTap: () {},
                            borderRadius: BorderRadius.circular(12),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Comentarios (5)  >",
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.9),
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.5,
                                      fontFamily: 'SF Pro Rounded',
                                    ),
                                  ),
                                  const Icon(Icons.chat_bubble_outline, color: Color(0xFFFF1414), size: 18),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 14),
                          Divider(color: Colors.red.withOpacity(0.15), thickness: 1),
                          const SizedBox(height: 14),

                          // Fila de Título y Nivel de Alerta
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      titulo,
                                      style: _placeTitleStyle,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "Distancia: $distancia", 
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.4),
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'SF Pro Rounded',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                                decoration: BoxDecoration(
                                  color: badgeColor,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  alerta,
                                  style: TextStyle(
                                    color: badgeColor == const Color(0xFFFFCC00) ? Colors.black : Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),
                          
                          const Text(
                            "REPORTE DE ANOMALÍA",
                            style: _subTitleStyle,
                          ),

                          const SizedBox(height: 8),

                          // Texto descriptivo adaptado
                          Text(
                            "$reporte e indicios de actividad inusual detectados en la zona. Testigos en el perímetro aseguran percibir fluctuaciones electromagnéticas severas y alteraciones térmicas drásticas durante la noche. Se aconseja operar con receptores de frecuencia calibrados y evitar la exploración solitaria sin sincronizar la señal con la estación central.",
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.7),
                              fontSize: 14,
                              height: 1.5,
                              fontFamily: 'SF Pro Rounded',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


class DiagonalCrossPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF2A0809)
      ..strokeWidth = 1.5;
    canvas.drawLine(Offset.zero, Offset(size.width, size.height), paint);
    canvas.drawLine(Offset(0, size.height), Offset(size.width, 0), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}