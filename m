Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796206804;
	b=QV2uTNE+rqiLT0x1DWiimlHWc9kOkoHqnESBC1Ak9sqa/MRug6fFNVl5d3WR8kpRAVA3
	 Ylry5HtTnTOQYbGkH8B/RBL3XL98LFph9Nxhb3Ti1xanijqRDFQUjCtjANydyAz//NG0y
	 aPyOzmN+X8XM5zHcvdB00ip0DBbIlvAeqouHpXlY0/cR34e77IUB8jlACa7K7+//eJdpz
	 kaYDFWn99NmlTAaqmYgujoN/SB5WI5Mca4CevgrLQN2OB6po4tYYwn/c+WFBza9QLYKeC
	 ZEtUJP1h3DeZY1tNuC2gGsg0fBb3ohgCMvm0ANwlBU8efkz9CRlDGtLlF6s0xgA/hKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1XrYvQYnwq21KOunQlsJcwHLhFk+pNF7perVSREAFf8=;
	b=mbtPk1y6kK/1i3wx0Ubp4DFnwcv04hx8n3nAlqhGjSwlri1FwYrmaNR6knM9+Mpq/Cxt
	 yarAQTWJMvwHl8C4UIYY5e06WomfQgahC95G+kZIY0Khyld/kZtra2tIwgLRRGS7tF81y
	 aRBMUfqhcnxdGrGXUpSonfpGri0pVSeDG9QwMjdnJ8TsEsvRA0EOrP7t0gwgeX4SyPZrb
	 Dt343YyWjfyJC51I66oYzrgHndhB7d1r/MuSM01b1ASkRPuYj/Gpxy0XyYaCskA/UBEqF
	 WqXc6jfUBO5e7hoX8xekGV/81RTLkUv7JgDgUeBbN8dJY6ZHeSCiDHgWxQ/Dpm/Us2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jYfW0aDT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y8hPH+gC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76574606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76574606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jYfW0aDT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y8hPH+gC
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p6Oi2201543
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:20:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1XrYvQYnwq21KOunQlsJcwHLhFk+pNF7perVSREAFf8=; b=jYfW0aDTnxTmO7/9
	dnMcrFN1tHL+6lkqqzWsSz6WbhSd/5X/cyGHVSHalmr6ivEUW3c2Ehgf3pmEN9nD
	k2avWenwvZSWNWO/aC5O7PuI982Vo0Mf2UAAFXpZqj7+w2reKfSeDVI35smqeYH8
	0xXkdD1A53gqQv2Iqdxp33aNhHdhyCMwEYkPXWglB0DacfWLz5/24rm83v5GaEZd
	80npmVEz4+/7X/Ysm5tv9GOn1M+8cx0SCR/QNXTxHNaI7ioiSy8yJlpF3pbZoAnA
	yJcSvxZDwqR6ZuplR9skWUJvbX2iiJQz7nezIiLocXT47ZbJef1NYBt+4l+DqDhn
	iV8WOA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3jah1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:20:02 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dbf67a45dso109502571cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:20:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796206800; cv=none;
        d=google.com; s=arc-20260327;
        b=gzCKlh22hxjx6oCn1LaUjEKY973Ti5VljXc1Kmvvmv8mb4GL8zaqBzOyh21/m5do+T
         Lqfkt5IHiuNbxBUEr7ksPAkSFYlmuSQzMgx0NH/9dIZ1tdoNxh36XxKPQ9n4Gs17EU0k
         yFJd1E+j2gH8sWbNHMbvn0i8Hg0emxU7eJnF4z6XIb+ICz9lbO9PYtzr7ckDHQjrN0vt
         67C6FE/AcWq/nzj485Y7jNEFgCPv5KG3pcsHg1QsXIAE9tLlnfT4SCnfrPjbtQocbwha
         tAkRfqx/ObSH7TkLYk/gGkVM3C4fRXeQxZLj4q2wOQU3L8iGXw3TW7O4YRgnCHRtefyK
         qlvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1XrYvQYnwq21KOunQlsJcwHLhFk+pNF7perVSREAFf8=;
        fh=YJegsuGtHI1h1fOf6KeHv8yTrSwGwK4H8Kd3f4qd/T4=;
        b=D4APe+HITHJ7DwFfj/kNlou5C+r7fgu2iCN3/iqx7Y/m6c+nIVzJWsfgEvoJDosBFE
         RsKgOejPD68V0LuBBiCW+sSTT6WbD8S1vPdCQZsr77VYx5YzRIzkXbulAO18guz3j+3F
         TUfuawA4Rqj4aZurnuj3WiX4ECqrBOwBFvvx60TrgbJti3i334W6VjIiHF+EdvF96ORi
         W1JBEtWVpu4kpCVfvsTR/9xMLk45GQgM0lnGCTvVqJSNadVPpGXqYAiLWryKPjUm5yBW
         pLMBxAda6+4o1QCxYu3oQRvg2LrzkEs4JdRC7y7pb/d9eiMnPCQZ7LYbLL98YfMgQXpR
         TgOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206800; x=1796811600; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1XrYvQYnwq21KOunQlsJcwHLhFk+pNF7perVSREAFf8=;
        b=Y8hPH+gCEUiCvxgiVlJFYbTxe4EQ2ojsgJaaMs/r95sAMzeW1ulSyXv2EGvt3inAPg
         lyzNYHrg9wgggSonzRRKw2aCErDWglAGHANFSkLg6uErP2aGR7ZhSjDbwiP5HeV9pd1K
         mUcU6ROcL67E8b3PrPWwEOHIhR15F97ru96m/Ziyfl/PLepZ1rU2tStE52faokjTAGjt
         2SCKDanyblr4W36NQj8v+dpsdjQaEmEIXLkMDSQkUPX+NdnRUCfjaT3LzxkmXpISAcoc
         DRy0H7dIciHXaBX/hPRj8+vi54dvOgW510CfDegOD1e3G1Q9qyQWorkFjcW/UNuV0PBr
         k3Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206800; x=1796811600;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1XrYvQYnwq21KOunQlsJcwHLhFk+pNF7perVSREAFf8=;
        b=ivpkEY3jL7xUIexFRKSjQoJXNWpR91H75ZRTq3MTslHtBvDO19FBX0n5NmCUI4TRnf
         PG/AazDF37qSBjjKl+KYTuBE0LniaBG44te9Pf8AnbZ0t6gaB6DHet1PXJFHVe7PgtOY
         64kj0Dj6RIrP1Tc3/dsrFY6hoK+EzlFO4daO/ls0jeTOXjM2XfkYJvvBV9zU2FRE3pze
         cvEPbIjX/LGwiOQAIph2AejRCdhKV4EtCsY3a21s0cLhbVR+365/lS74qRoguWRA4jnF
         8c2lDYAsX7abSyuWAtZ7w/IJA7ZJF2eCETl2ZQ3S8jTfEx56FYEW9W67L8R37KVfeAM5
         4GLg==
X-Forwarded-Encrypted: i=1; AL+hErE7bU5kuwADYPxf/R3VnAlIL1CQl5q67vGWzqWP4AIPRM76esGC/rgjfdIRTq5LHNdcyY8CXy7vfP3fva5Y@vger.kernel.org
X-Gm-Message-State: APuU4Z8CxPOJEdoVVEupL9c90SvJVVdV2wgJJGVdMX1vHEXrT5W7hR4A
	XSwNvA2s9ZeDp5YUG9m8LjxAtNy6WqyfqCEnY90l/h4pKAuL4qSMouAsV6PUDbdZ4ZtYlD0mbyI
	ASTGIEMGTnIvegr1YS0afXlZP67IFwFIffcQf8t7vpZAOpWZD4gsmKOtSqJZPKUKapaZvkZ+vl5
	RcDnSqAGNQbyBv8FYfYh9i3eo7HCj/jacC5UKa3QzZj68=
X-Gm-Gg: AZFdTZc9UjdLugLqX8MKrhb2SqA3rTKQLIKZ3j350Myn+zWMam1sCa0Q78bDixDpqqg
	T3nSJkxD9r1cydwMCVU2t/uOarOWzWfF4KWzITVPQ+NN9hh2MwgJPy96r4gWjzbosd7S2J29hhJ
	ce60rnGdIFfQf11R07cvd4fJjwCaKyXhDFZL9lZWPaoIuzLEXsUTdCEWQyjYqUNeYrxv7zkGcNO
	2g2ai0Mvjv2yJ8I7TkDz6h3XdJS4MVcgdMXePdOwHioGSBOwL8gb4QGC733gFj6g+x0pHDbpDw=
X-Received: by 2002:ac8:5a53:0:b0:55d:36ca:3d59 with SMTP id d75a77b69052e-55d769b8650mr794851021cf.12.1796206800534;
        Wed, 02 Dec 2026 02:20:00 -0800 (PST)
X-Received: by 2002:ac8:5a53:0:b0:55d:36ca:3d59 with SMTP id
 d75a77b69052e-55d769b8650mr794850681cf.12.1796206800010; Wed, 02 Dec 2026
 02:20:00 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com> <20261202-mhi-suspend-fix-v1-2-451bdce5733c@oss.qualcomm.com>
In-Reply-To: <20261202-mhi-suspend-fix-v1-2-451bdce5733c@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:19:47 +0100
X-Gm-Features: Aa3M54rrge6sHXbXAtYDSyDLxefi51TWj44aFNdphdi1HuPR57lIh19sdp5QBLk
Message-ID: <CAFEp6-2_Zgnj72HgV4Wppe-at1_wK=SiJqeL24LE50AUhoFpBA@mail.gmail.com>
Subject: Re: [PATCH 2/2] bus: mhi: host: pci_generic: Use mhi_pm_suspend_force()
 for system suspend
To: manivannan.sadhasivam@oss.qualcomm.com
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Len Brown <len.brown@intel.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0ff0d2 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QyXUC8HyAAAA:8
 a=12edDtJj_M_IHYtpn3cA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: UHoAaRds00bBT6UeO0aopJwSoVwg71hU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX07ZzJ9IAZQhj
 3kjyiq9nFUjvNRiH4DeR370bA+MttRSpfV/sJQx/VTcOarUqyctOWo+X2NH3GYsZdUyPFJcwny2
 OnsYBtINsjOsdLJFnL3i6Paq2ENzXPY=
X-Proofpoint-ORIG-GUID: UHoAaRds00bBT6UeO0aopJwSoVwg71hU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX+xj9NxS7xlC1
 kCxqbwqblworJkVIqOCc2eMrTRHzI5Ib3bM8zjP9fdbSizWySAwRJFJvhOF7XXPeCPjjgnXpMU5
 WLDP+RNVYrOm9BEw6eaoLi4p5M/WLBeG8f9yddlLKom4fxUh9nynNaJV7S4t6K46/thjVQIkk3T
 +aCWdZMmey42HPQiFc8Jbg95rQn+OgoXxaEtQCWrZ/KYE6aJ0axlKQhB6ImjnxxBg8v/LxzYC+d
 z2aj9MxxL/5Zsr4RLKXPpD7gHhlsxk7mwtlExIfX0U31XP7p+IfEYW0x8Sae8Cd4RMsiK+Pz4zM
 1olOAHm0Gq1XjNcuMALRlkVehIOqteftaRuReNcsLoFxKjqGO4LciZgZ3X4NRburrPhbeW/Enip
 2Ldg6RVz7lhsdZOyVVDj8PpbS7I2MDRgmME5iIVmKNpm10bo1AgeYFU7/nN/VgMsr1FrHIGEbfE
 +yzy+in4gL1QLzwQ0yg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040

On Wed, Dec 2, 2026 at 9:44=E2=80=AFAM Manivannan Sadhasivam via B4 Relay
<devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org> wrote:
>
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>
> System suspend reuses the runtime suspend callback, so it inherits the
> -EBUSY abort of mhi_pm_suspend() when the device has asserted WAKE or has
> packets pending to be transferred. While aborting works fine for runtime
> suspend, it is a disaster for system suspend, because a single driver
> aborting suspend aborts the entire suspend process. This is what happens =
on
> Qcom Glymur based laptops and Lenovo Thinkpad T16 laptops, where a failed
> MHI modem suspend aborts the whole system suspend:
>
>   mhi-pci-generic 0006:01:00.0: failed to suspend device: -16
>   mhi-pci-generic 0006:01:00.0: PM: failed to suspend async: error -16
>
> To fix this issue, make use of the new API mhi_pm_suspend_force() during
> system suspend and continue using mhi_pm_suspend() during runtime suspend=
.
> To achieve this, split the common part of the suspend code into
> __mhi_pci_suspend() helper with the 'force' argument. And set this argume=
nt
> to true during system suspend and false during runtime suspend.
>
> If the mhi_pm_suspend_force() API returns an error for any reason, contin=
ue
> the system suspend as there is nothing more the driver can do. Later duri=
ng
> resume, the device will be recovered if needed.
>
> Reported-by: Len Brown <len.brown@intel.com>
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=3D220020
> Reported-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Fixes: d3800c1dce24 ("bus: mhi: pci_generic: Add support for runtime PM")
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>
> Cc: stable@vger.kernel.org

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/bus/mhi/host/pci_generic.c | 18 +++++++++++++-----
>  1 file changed, 13 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pc=
i_generic.c
> index b1938c55ffda..9eb7dbb68d2e 100644
> --- a/drivers/bus/mhi/host/pci_generic.c
> +++ b/drivers/bus/mhi/host/pci_generic.c
> @@ -1694,7 +1694,7 @@ static const struct pci_error_handlers mhi_pci_err_=
handler =3D {
>         .reset_done =3D mhi_pci_reset_done,
>  };
>
> -static int  __maybe_unused mhi_pci_runtime_suspend(struct device *dev)
> +static int __mhi_pci_suspend(struct device *dev, bool force)
>  {
>         struct pci_dev *pdev =3D to_pci_dev(dev);
>         struct mhi_pci_device *mhi_pdev =3D dev_get_drvdata(dev);
> @@ -1714,11 +1714,14 @@ static int  __maybe_unused mhi_pci_runtime_suspen=
d(struct device *dev)
>                 goto pci_suspend; /* Nothing to do at MHI level */
>
>         /* Transition to M3 state */
> -       err =3D mhi_pm_suspend(mhi_cntrl);
> +       err =3D force ? mhi_pm_suspend_force(mhi_cntrl) : mhi_pm_suspend(=
mhi_cntrl);
>         if (err) {
>                 dev_err(&pdev->dev, "failed to suspend device: %d\n", err=
);
> -               clear_bit(MHI_PCI_DEV_SUSPENDED, &mhi_pdev->status);
> -               return -EBUSY;
> +               /* For system suspend, sleep anyway and recover on resume=
 */
> +               if (!force) {
> +                       clear_bit(MHI_PCI_DEV_SUSPENDED, &mhi_pdev->statu=
s);
> +                       return -EBUSY;
> +               }
>         }
>
>  pci_suspend:
> @@ -1728,6 +1731,11 @@ static int  __maybe_unused mhi_pci_runtime_suspend=
(struct device *dev)
>         return 0;
>  }
>
> +static int __maybe_unused mhi_pci_runtime_suspend(struct device *dev)
> +{
> +       return __mhi_pci_suspend(dev, false);
> +}
> +
>  static int __maybe_unused mhi_pci_runtime_resume(struct device *dev)
>  {
>         struct pci_dev *pdev =3D to_pci_dev(dev);
> @@ -1780,7 +1788,7 @@ static int __maybe_unused mhi_pci_runtime_resume(st=
ruct device *dev)
>  static int  __maybe_unused mhi_pci_suspend(struct device *dev)
>  {
>         pm_runtime_disable(dev);
> -       return mhi_pci_runtime_suspend(dev);
> +       return __mhi_pci_suspend(dev, true);
>  }
>
>  static int __maybe_unused mhi_pci_resume(struct device *dev)
>
> --
> 2.43.0
>
>
