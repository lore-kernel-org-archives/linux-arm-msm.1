Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328406;
	b=Vsq3kNUjM2SKSYt3HEcQfwyoNjo5jO+M1vG5NdyrRRVaGIxoMElmBkmigvYsk7kKuKud
	 tMr6C2jvT+9+mZoL0ny/hP1bUeIv+M64qc1fjoBJu7dgEjgvMRAs+EOsGsR0K2lTrSoeU
	 0kvQncnUE7dU2yKAA8mH6dqgH/U4bSxwIm26Z/QKnSWxBdgchMg7aVV9T2jQLMICzOX4u
	 BJ0ex6M5zZIn/aceGuedeiA202LgGO+Z+h2y74m2UTMl1znWqnsUi03NEnzGcqYc230j7
	 gJ0lUbJoevGnLt10u9Y7wdBKhdvNYOK5DbjmdBQGcOauTXVnrUAmr3+gpHIrqDKMGgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328406;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kNl+lQmdN3Gagxr9AUiUXNz8CRLDYzLpis7X6IqGbC4=;
	b=fWoVOTg1eNmal34D/cwbc8pfclPvjNTotriZ5Nl+H7JICTShVe65tBG/zZEkiE4w2A84
	 F6TKS0RUp6TAOPYqUvOiuxWWAeU2Mvf8L/7mNnCw12296AzAlbFzwn1e3VRyxvqrpv+WJ
	 XdrJTg4tTxW/J6OkB4nQEeB8pkjr9XjFROtP0Lr6Lig6cLKsTYcoReqht75H8PTRE1POw
	 bVJjvYT+iDHeYlwvyT6UYyGyLIREpVy+A79m/g/8EyVvYGRMyb7Bk5CdFVO2txZIPpxRQ
	 2dZXpuE6ewkhuAJLgYf9kZbJkkOeZrQom4vonBdXEccW89zr2vB5eu2bZVQACFp8yTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LdksATXK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CA2EE606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LdksATXK
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C61051F00936;
	Tue, 15 Dec 2026 09:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797328406;
	bh=kNl+lQmdN3Gagxr9AUiUXNz8CRLDYzLpis7X6IqGbC4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LdksATXK3nyDz4VoerVuubxNSAL4rp5h4U6RjxZDD2DEKdYA0Us8mHOEkccoM85dc
	 x5gw9RJwW2FO3a6h+JU8Jzu39EQj8rMr4cy0SewHy8AMCmeG7WYCdxx829HNzMuYb3
	 vk+tXAM++Sxka7AohsLkhwLkf8KT8TpYatuADKaUw5gkq3ImypEe2HqbZwqO+b6nHM
	 nHf+vGqzv/sYJRMJE1+JqVZu0RbZR9lHkNFPZlNefrS2VDG3RHgEFDcCIzs3fF8xNV
	 i1kXvL8NXdD21PDlUgSBKqBo1eMuCkh3F3Dim9aKyUT9W+4V1kiQ9L7qNtmcJ8QcSl
	 FV9bRKnzMke+A==
Date: Tue, 15 Dec 2026 10:53:23 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: pd-mapper: add support for Seca
Message-ID: <2y3le6y2jhmhfmkdymu3in3qmhghggf2fjzzph73kixkhxv3z6@efwuzl6mmmag>
References: <20261214-seca-pd-mapper-v1-1-727e8e001ffd@oss.qualcomm.com>
 <a8336671-696f-40af-99e7-7dc188ddb09d@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a8336671-696f-40af-99e7-7dc188ddb09d@oss.qualcomm.com>

On Mon, Dec 14, 2026 at 04:46:01PM +0100, Konrad Dybcio wrote:
> On 12/14/26 4:43 PM, Bartosz Golaszewski wrote:
> > List the domains published by the Seca DSP firmware. Unlike on Nord,
> > the second ADSP also exposes an audio_pd.
> > 
> > Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> > ---
> > Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
> > slightly less powerful cousin of the Nord SoC.
> 
> "your cousin Nord can do so many TOPS.."
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Konrad
> 
> > ---
> >  drivers/soc/qcom/qcom_pd_mapper.c | 17 +++++++++++++++++
> >  1 file changed, 17 insertions(+)
> > 
> > diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
> > index 9e2e7c8cf943516c13cee50202488629c06dc536..5a40a8367e41c0ae4e86c73f22df3a4698e49f39 100644
> > --- a/drivers/soc/qcom/qcom_pd_mapper.c
> > +++ b/drivers/soc/qcom/qcom_pd_mapper.c
> > @@ -277,6 +277,12 @@ static const struct qcom_pdm_domain_data adsp_root_pd = {
> >  	.services = { NULL },
> >  };
> >  
> > +static const struct qcom_pdm_domain_data adsp1_audio_pd = {
> > +	.domain = "msm/adsp1/audio_pd",
> 
> P.S. doesn't nord need this too, for all of its ADSPs?
>

All ADSPs are there. Am I missing something? CDSPs are missing though,
I'll send a fix.

Bart
