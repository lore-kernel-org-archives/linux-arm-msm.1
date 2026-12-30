Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798654284;
	b=18JMPci6fTdTSk8pQTAAR49ETVwz3RJlPCzoiXRH+UyqHe90E9MQiVnAOT/q7UadN+8j
	 zCvDHwtPTRClnGgL0J67YhnzNPLKtM5K80CxI2hRD0p7eU8zd8X/93u/KYSEeAZ7KBHK4
	 Qk9jsdG/QOqAlW0Hl5Y3VIXVwzmRefYBbOQd51Wf0HpA53iIGpzy0PYbtS5BobiYZWiYu
	 DIK/3oVq9/injy0VUKeYR+lTdaQZfbMQzoGbUJCqIq6/5bVi9dIrQjoP0UfOoaklVwVA+
	 JExmm+nwpe9251bRudh84zIPuXC230mEdu8wP7j15QQ+tZfq4TLWh5APMJrfd7pM+SQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vJeTYN+6IYvdBvgDupYDvlVLUSYxUX4G50O5iskfXG4=;
	b=CVtkj2nM5BfzcNzUDvtyaRzqd9EueIlCOi21Y1YP7TLN7zXgyOau0/vplb9RK2YoiUTZ
	 IBmNhXnfG8ayu6LjvKQHyPoTsRmzX+8o6QZY9FKo4WUP2pbXTbZUkffXst/6LjQkvucPL
	 ICK9BoO1nzE2+y4UJNJOskrvnXywVZiLNd0h/h7AHX8YI/tF3zjH3mwHEYYAjLZFfMUbn
	 xRPO7KOfLr5LTAsyGN17MSVpQL8EpbTEKUk6EnGcmzetpgZSRl3ENA+aT7UKT9e6g2XyS
	 VxCkSZ9PhgNeAQJnGjnscR/hud6m3qkbzUPX7f1hEoxjz3arh4yFn7rpLzKmdyRoWXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZsq1AJF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37552606A685
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37552606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZsq1AJF
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-6825419e42fso2953815d50.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:11:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798654283; cv=none;
        d=google.com; s=arc-20260327;
        b=M9v7CEcMfljmm2ZViVB4t433kfKADf+fKk5z7qgYeiVGxiX6qnZcPZk5+eh0rpFxVA
         QzOJyNfxZ1/77SdfFwkq5KH0g7MwP47PyPzdOFNZa5FpGCiDAyxU7Cmp52hYfFUWNAa4
         oFTTdN+pNwsuuLAl+RFl7RRA5/UZeUAh2Fb7eT4hLdkxnB4EmNN89JCNOFscmoi9kvDc
         xxycI38Ya3Fa6hNaCIWDBSAheC8R1n9cz0Y8cKeQPxKi+3vSByvL/dqsD2pHwCDksLmf
         /uvndHYM3To2TXYuiZIRLHv6V5EpU9P5CiaVOq+LxxUu9p5EsBUSJV1HYcglaMKmJAZ9
         JcbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vJeTYN+6IYvdBvgDupYDvlVLUSYxUX4G50O5iskfXG4=;
        fh=H3E1bZqNZzAt3uvxa7bSNqgf7R54BT5KNEYmFmICSNA=;
        b=YT2+vNl+Ld1wta2qDqUHp28bMk7AGKTEQ5eoBokMawkOW49uG0Bxt2cre+6RGIFN2+
         za+lwUbaFpNppslYwXbbcET+eqTKg3qRlTIFJwIS6Q3H+I+0qlIoSsNpBpky/zipgNiF
         whvl1rmJSaR8vx7EmamhlOosIhLrWtPCmEGCz9i4ACl7+qgjhAyv6QITn4FEyRAmGKdM
         6y29dD3TZPbCgqPHbXTM92eTfUBx81YBAG+stX5xrDFog6DCib8WK9XlGmP6diYoNBse
         RGL18cTykNLSwG6o+1jfY9ve0qztu8blTbUW1E7AzY9mEFKJ5SE+jTLV4Li+EcndZFqI
         Be/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798654283; x=1799259083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vJeTYN+6IYvdBvgDupYDvlVLUSYxUX4G50O5iskfXG4=;
        b=EZsq1AJFOpFwLdtOlpZFhWgy8oLMUd8E3/gqYrsUy2AsxcChiJtcfdNKv60DP6Shpx
         k5KmBZgZ8MSAqONA8S0vecxsXVTyIBea8mQpV88Q85cgDWZmdShA+xrzyoG+d2nm9LiJ
         DAkMmN2APbtoqLZKadSA+F30HPm9H+RUITu2sP2a49v4w02l9DPTOvmRSYNBos1ymj3J
         5RPDHOkyQbWqHBYuAJK0Z6sWC1ZYm6pgynbeM2m9RYohMRomZrSrJEm6Tg6kBQUqQFUr
         EXcJ5u083+3eDZsRfegjXUJHWMg+shMIpf0WOzvnCKaknVsEpmr1URJ1XqQiYt/lgStx
         Y+nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798654283; x=1799259083;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vJeTYN+6IYvdBvgDupYDvlVLUSYxUX4G50O5iskfXG4=;
        b=lXuZ1YTeSrrVeTd3khdrAWd/2o4CRhN9hlSC7etV32nE+ke0czCFXHtHcBQuK89zwp
         OTrm6FKPJvvW66LWpz+zJLRb9DZJaqs2fu1tifKYG0xh0ka5QX4lS9isW0jvzM61/cua
         cYn//parsPOwol8OmacM0cpRriylPUqddX9XY4agPmZMyBA6/sk3yxQo8kSpz288pwVB
         CCbCWPplado8jPFAAWlNq4DVuHLsZ486E3fXFYcWJn03Yb9ua3t3GZs9SfOrIhI59znN
         IifdP+pDkhdISMh4Jvyw1x9/shZhwygk7X6fAAbeY5P4iqWT4W/tCyS0cOCIkj9+Xbag
         kqGg==
X-Forwarded-Encrypted: i=1; AL+hErFYEVutb9x2j369ZJyPdJKvbK29rr/XaKJOANnYTVqn5zTuKUrFhWMOTKPu9kp8fEN2n22M1nw2aSVHJo2W@vger.kernel.org
X-Gm-Message-State: AB4q+uEgKEzHckIUDmxhLVlpOIPf0HkY5rhspd+ikG9JpdgEQ3PM6kIa
	XSYTO/NGdeiOxCpKDBP9yTh7bFdvKRidYN8r0oTb5tq8wNGM40xh9zkKTJ2fyLj2y7LW/a2tTqL
	4GbB0nQr1h/OXVzbJUMsL3AgwUnO232o=
X-Gm-Gg: AZFdTZf7hjb3nIcQDhuMb8G1vvIx6QmpHgRIqGchvB/2pZEaHCh0AFE6f+ahQQnDX2z
	XMPI4zJH8mC0VMX3z+SBDQI9X7i8pVnr/UPM81V2zKIuwz1TTDLAJbKC+TQrJLq8SOyQbupxcTp
	27s2bvEMq+7pFnu/PWIIGbQEwFk4vXyFbdHVSiy7Hc1QkVtabzdR1dTBYe5Zq0XgOd+GzjmLRy0
	8nQVNaNURe+IWvwx9BTzxpD+KezF1gK1yQXkAVvRG10MbWVbiTabBcF4fgygFz2CZSO7up7qglJ
	10TQNv7nolLA6SYkhnsnzBto7+RWXhuegr+EngLsgmDXGupOlGoecVHmvCr1hccixubdoag5YfS
	FQluDEe2OgDhA+yNBkL1FkEPJqVspBgLtK8dqTnkKnFXAGUYoaLTzwgKPxRsd8lAeRZ4QAT/4AO
	d6O0agOVbXZzmcCGvSDGEdLxmsmfbytdTHhT4ffyi6Y/Ra/a8=
X-Received: by 2002:a05:690e:1c07:b0:682:240a:7680 with SMTP id
 956f58d0204a3-682240a7c71mr6858871d50.35.1798654282991; Wed, 30 Dec 2026
 10:11:22 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-2-4605bb83dce9@gmail.com> <68550716-844c-4eff-8135-c1a2a909197b@oss.qualcomm.com>
In-Reply-To: <68550716-844c-4eff-8135-c1a2a909197b@oss.qualcomm.com>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Wed, 30 Dec 2026 10:11:10 -0800
X-Gm-Features: Aa3M54q54u8IdquEAV_XJv_I3-ngCJaZZfxuDBiLXWD9B_Pndk1th1VdwfhGKAo
Message-ID: <CAPaKu7RYGtvyYGxg6kLhYvLS8THq7b44RqJNcKnS_wJpE_ZW7Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] iommu/arm-smmu-qcom: use identity mapping for X1E
 Q6V5 in EL2
To: Yijie Yang <yijie.yang@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@oss.qualcomm.com>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, 
	Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, linux-arm-msm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 7:27=E2=80=AFPM Yijie Yang <yijie.yang@oss.qualcomm=
.com> wrote:
>
>
>
> On 12/29/2026 9:31 AM, Chia-I Wu wrote:
> > When in EL2 but SCM lacks QCOM_SCM_PIL_PAS_GET_RSCTABLE, we have no
>
> The code doesn't check EL2; the condition is "DSP has iommus and
> firmware lacks GET_RSCTABLE".
When in EL2, kernel manages iommu. But yeah, I will drop the EL2
reference and improve the commit message.

>
> > choice but to fall back to IOMMU_DOMAIN_IDENTITY.
> >
> > Assisted-by: LLM
> > Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
> > ---
> >   drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
> >   1 file changed, 13 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu=
/arm/arm-smmu/arm-smmu-qcom.c
> > index 583bd58fc7b5c..3a743ce3d89ce 100644
> > --- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> > +++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> > @@ -436,6 +436,12 @@ static const struct of_device_id qcom_smmu_client_=
of_match[] __maybe_unused =3D {
> >       { }
> >   };
> >
> > +static const struct of_device_id qcom_smmu_pas_client_of_match[] __may=
be_unused =3D {
> > +     { .compatible =3D "qcom,x1e80100-adsp-pas" },
> > +     { .compatible =3D "qcom,x1e80100-cdsp-pas" },
> > +     { }
> > +};
> > +
> >   static const char * const qcom_smmu_500_tlbival_errata[] =3D {
> >       "qcom,eliza-smmu-500",
> >       "qcom,glymur-smmu-500",
> > @@ -617,10 +623,14 @@ static void qcom_smmu_write_s2cr(struct arm_smmu_=
device *smmu, int idx)
> >
> >   static int qcom_smmu_def_domain_type(struct device *dev)
> >   {
> > -     const struct of_device_id *match =3D
> > -             of_match_device(qcom_smmu_client_of_match, dev);
> > +     if (of_match_device(qcom_smmu_client_of_match, dev))
> > +             return IOMMU_DOMAIN_IDENTITY;
> > +
> > +     if (of_match_device(qcom_smmu_pas_client_of_match, dev) &&
> > +         !qcom_scm_is_pas_get_rsc_table_available())
>
> Why SCM directly rather than qcom_pas_is_get_rsc_table_available()
> from patch 1? If it's probe ordering, please add a comment.
Also that this driver checks qcom_scm_is_available instead of
qcom_pas_is_available. I will add a comment on both points.


>
> > +             return IOMMU_DOMAIN_IDENTITY;
> >
> > -     return match ? IOMMU_DOMAIN_IDENTITY : 0;
> > +     return 0;
> >   }
> >
> >   static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
> >
>
> --
> Best Regards,
> Yijie
>
