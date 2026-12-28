Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798448179;
	b=1yWWkWSKV3O8IdP5wpPKVI13SM57MIRuefl1xsg72V+hWvAV3lxhjCFqc5X262NjGmkF
	 70t3l/z2uMyoPR14Ktd5Vo5uli/cURLVmLj+ACXIb18HaV5HSqrrqByJ9UG8wKvdAq5zy
	 WuhQ8AU5oxJcWta2lTuDhaxuKprCNTQjjWtW9mbW0kgJLd5BoTKzOanCs79IWx/usrmBA
	 vuDwy8KeYH3BxO4KYr7Qk2NFpcb/bER3BnFYLhc6rX51Qwho4UPFa+Au5ttjUMGRXJ4hm
	 y4R35erCQCvZa7uL+66XgPnC67NPpX27vXRBfidSk7vmZH8q6xtynucITtAo3DLin8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
	b=3CeFeWFnNwHL7g9bSjDjM49Lrt+TB9QmRtIBkZG2XlstpbsD5pfXAAv2G5YqaLoXdwJc
	 TjF0xkv/Nagty2Bx7VFLU2nfS8Ct2XmJQSLjCbM++lBQ+Cm5wDVE9v35GcwqptDtwbufi
	 HqYtwVDefiBGG/UHtPbAD/0wI+8pSe6gHJ1DBeB+1q1ekQKFRUzRIc6EGewfjLrVfhKul
	 vdX+hXtr18mXd3gQM+s9GhfJKrvZuFkCl/1Z4oEEVEW8bzh2ErHuvNEzkqYbU+MPncEon
	 W0aXKQka1SgtCgDUfOIlqtfALtBZet8VBInNnxILKyoaq+/cyCi+MFcb62zn8moeS7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZMJiE3i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hrrEtnlI;
	arc=fail smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22782606A683
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 08:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22782606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZMJiE3i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hrrEtnlI
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7osst1537579
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 08:56:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=; b=EZMJiE3iEO1Z8QWT
	RaLUcr0S+Kv+qLGmnckar5lai7bq8KPq0rqFnqhMB28RLk0DskTKnJN6qbjJeeiP
	nFMbsIIZjXpbF8FDvDp3Oa45AhilkGnAmPPIIWxZSXEvdegG00qGi8sSO6Odbmin
	pOqkyz6ljks1YZAefFcGmNuOZcmI1zFkvXLvDWqouVbpZeFu+7iikVGfCnfElH/t
	QEPCFI2nTmRIoklwuUd6HbRb74OiffpMyyAd0ffVO99ltU9pHRwfEzC7JNQgqnyQ
	cAWTNzy+9HC1BtFGYioSdSwaTf3t5s+Tel9QcTJKNYwWaU2Phzkwy4WY9n8mTcem
	N1R9IA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9vggt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 08:56:18 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbcb19c339so4998060a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 00:56:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798448178; cv=none;
        d=google.com; s=arc-20260327;
        b=gSvmdvjV0HIEvuW0r4N8EJ3gtE9ZhrE4mUFeyv6N6+9HJokn1dgo7vyJrFrYTafTl2
         Jsbigz65hvVtY862jnG98cnQE0IvT/dKGAQZJYr4fmWt7Fch9QnFTzSm4MuMwVtSnphP
         rVXoszAG9j4l4USIHXzVhKpGWwCUhKbRmfIigVSESkMjmvRx2UXrcHQgVANNRztP3Jqj
         mADzVZdSzNuAyzpm1UQWJ93dvfVCAvzGjAnpMYcPC/fL0sn8cUVCMOIDcPGSitoUN95p
         FukjVca8wx4k9/MxnccaxEVBKPW5W1YGafrLfHZUkNcCCaUGxxnMSui+QTYRlS20nRdZ
         dghg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
        fh=nNWtP3R65G+nQOLek/nTOO7kQBq6GC0Jf08oHBMcOoI=;
        b=ib4Jd9HGdEHCZLSPK/P3ktqrq0GOXCtM+Z6wUSVhOyjZyM5eTelPyGfh8eDuDVww4Y
         niMAcvaGWJjEiV4rOjpIvKLE/C7yB3tweSBXHURQ1ZsLbITqqsQHeBXCeh8ONgHl15CT
         cU6gDq2Dk5GLhr3d9h64Q0bjg/1ZAHALW5jQuQUt1EQkyR67uyyXmPvEUAYJ/fweSDZv
         qqkT6MkgE5Ku8ANbDbsEOkH05EMQvu0O7h+yAorVzR5UrUPR3XNjYh2D+2x7OY7N5JdF
         Wid2pAuKUPW6cDkhmRtR2UCy9Lmc8AefruVy7ZRLFXiNIF0zaeC+WNcy9QbumMwj0C9l
         QZHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798448177; x=1799052977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
        b=hrrEtnlI3N9HPqyhJk0KKuKWHyKKOCWfS2PDEKpkQbItQrcmsIpzIGeXB0JRrGAbDF
         CXVK8XgGZIWSZi4bMOLmAb1Cl7sOhWewYfQKkHF5h0n1j+LD3AdYEET0Uj/HEO722fQh
         lOa53lRPlUfH+yDGNdWrpy/0rrgcfVpGvt5NzTZpLFO7L+B2o8hFOiIbfo/XwrDwwik1
         fW0zIYMtRhqAwFXLW7FykGt70aXZ2Rway/TXqmyhZ6tt9MhVJZpNggfy3FOfDPOYjgry
         3s55g++BbO6tHZzysfeX7kn7iEb2kym+DbnXGZ0QTcF9iCfp+ByiXFgOA1yPa9UelQd5
         TkZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798448177; x=1799052977;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
        b=FpBmUvz+NGh1gxw7QhqoFtzN/q8Yd584FtQ38b2FF5feHjcjYctCDiD7TLwsnoEBng
         WV2OFNI1U/RhVeq/0JxwUyc1Y0i1FHE9MZFcctoCYV/rMZuUINyN11M/s3tgk7fxdwoR
         rTwXdp+uUzWvb7beRO0QfjopRSi+y7SWH/k0YyltlG2pCk7njxw90dR6vsvRsFqwY6bb
         PakBVGrjoNpW7jok4taBaEViEoTFJzpKuOjMiNgaLOqEhbjFsdWnGv13P/pFwTgGktzV
         Tn74/+OxiZ2MwpxZXfwY4thBHBnPYQfiWUH9oJLpyMy2zy8UaXllCAvIFz7JipMUtSiT
         kr6Q==
X-Forwarded-Encrypted: i=1; AL+hErHnftM3IxK1Ic3t01pjDTJjq8z+LRNWDNFi46BDxY+wCYrKRixXiWcBHLsJGp4q+kM4phN0BGI+Vbt5uok7@vger.kernel.org
X-Gm-Message-State: AB4q+uEGkdlGcZnzvZ5wf4Tp0T1EYQufeIaUR3CQaekSgsM+SqrJDHOi
	W2G+w6YRwfV199gqhc8VepvUBJnyQJ/6aHvbxbn/iaqIK1th+jHWN5ax7bhq8P6fKnKhrSlt3Id
	ESAzzdSrGFXoDJjVm9tiMfNX6vnubUCtPrCm2MFobNYzQTqwTBuXRVtJWfjAZObb0tiWHa/MpAF
	EywVswrT44AK9oyaqLGZ0YRjykLEXjISEMDAQszOVWlug=
X-Gm-Gg: AZFdTZdaMUObm2Z5MpXk4hWIKpxBxTxm26bk67omuJdGMVgFO42Kboi/T5FRhSGkMym
	fxoM6AYZ98/J1JcLrV6PPYzIccOtHwY0cx34sWaifSrTPMhwyG4oTJtHOoAvw52/i339OSlnHeP
	TS9/QVLPnp5mLwYLmh9gj9VMcFPHH/ISAKy5gLNRDZocq7R4zpd/wkAX9RmXVKSadYRT/C
X-Received: by 2002:a17:90b:4cc4:b0:3bb:7615:16ad with SMTP id 98e67ed59e1d1-3bbbb7c3c37mr14626647a91.38.1798448177500;
        Mon, 28 Dec 2026 00:56:17 -0800 (PST)
X-Received: by 2002:a17:90b:4cc4:b0:3bb:7615:16ad with SMTP id
 98e67ed59e1d1-3bbbb7c3c37mr14626624a91.38.1798448177030; Mon, 28 Dec 2026
 00:56:17 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com> <20261222-qcom_xpcs_nord_emac-v2-11-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-11-8c0578d96f8a@oss.qualcomm.com>
From: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:56:05 +0800
X-Gm-Features: Aa3M54olIrouEaMbNjVMhLWYArHHaqXT1E35apTXOl21XwxxkPjxqXOsbT_2p2E
Message-ID: <CAFkd8hssezaAwAaV8EpObRsPYKhL+Rs++WjZJOhc4b+T_Jqc5A@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v2 11/11] net: stmmac: qcom-ethqos: Add
 Qualcomm Nord support
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b322432 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=JN-hf5tXmoubMetvxQEA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: hVe9i2y80fLN90e3PnKQnYC0Sl2Pi4eK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNCBTYWx0ZWRfX1eoe8DofwlfI
 pFDQ3s4Y4L9rHTJNa7/LXZLjBshJ1ap2rp3AyYZpXsePRvLaYFLL3E2xZbOWGmg0RVAG59QfC30
 qWtPnEAma0544so1W7iCDblSYIV3GZsG3hv5TmhRly6NINpGhBgHJG8Oipyoz8Hns0PtNf/CjCh
 SRR+7gaDAjuYIMD9o7Zh9GYG+PfKtJfS2+D3+FsEENCGGUCsrsupqErwFsklv779qujvcwMh9l2
 fwNiN3nE/iFdYWMI0Kb4H3HLTR/DnBx4h+mjbFePUWFPOR/b7dxuvOfRIN+vRJBk7zXYV0xZsJk
 U/j3kmDuC3AcvSavJuV933ylR/9IKcMHKOKhgTXm8vxhj4PXGnH8Lc4r6D6tidNc3lxgw17QfWx
 eb5Nazi5y+mJEakDPW1DNo/gftQJXVkITuRYn76J71tmlGT5hLPKELRkXggaXxtjiBjZjkrsEqv
 AxPJ/zhFI6lb/a0v/vg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNCBTYWx0ZWRfX99mik0LQhn6P
 8N0NTNjNFSGjxcTfIFGUMFiaAuCyeLWURjbRGpy5Pa995S6Vp+Vn6bpQzNvW/HKrj0zgCglravG
 hqrcTOBqeg5genRLuynPkXaqAYa/mS4=
X-Proofpoint-GUID: hVe9i2y80fLN90e3PnKQnYC0Sl2Pi4eK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280034

On Wed, Dec 23, 2026 at 1:22=E2=80=AFAM Mohd Ayaan Anwar
<mohd.anwar@oss.qualcomm.com> wrote:
>
> Qualcomm Nord provides two ETHQOS controllers based on the Synopsys
> DesignWare 25GMAC IP.
>
> The Nord integration uses platform-specific MTL queue, DMA channel and
> timestamp register addresses. Add the Nord platform data, describe its
> register layout and configure the wrapper for the negotiated USXGMII
> speed.
>
> Add the platform-specific loopback control needed while the MAC is being
> initialized, and configure the Ethernet SerDes for USXGMII.
>
> Disable EEE since it results in an unstable datapath with the AQR113C
> PHY on the Nord RRD platform.
>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
>  .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 182 +++++++++++++++=
+++++-
>  1 file changed, 177 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index 8ae1fe3beffd..11fe754de03b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c

> @@ -947,6 +1111,10 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
>         case PHY_INTERFACE_MODE_SGMII:
>                 plat_dat->mac_finish =3D ethqos_mac_finish_serdes;
>                 break;
> +       case PHY_INTERFACE_MODE_USXGMII:


 USXGMII needs to default to phylink in-band mode on Qualcomm Nord.

  Without default_an_inband, phylink selects MLO_AN_PHY and disables
  USX_AN on the AQR113C. The PHY still reports link up, but ping does not
  work because no packets are received (RX remains zero).

  Setting default_an_inband makes phylink select MLO_AN_INBAND and keeps
  USX_AN enabled. RX and ping then work correctly.

so
          case PHY_INTERFACE_MODE_USXGMII:
                  plat_dat->default_an_inband =3D true;
                  fallthrough;
          case PHY_INTERFACE_MODE_10GBASER:
                  plat_dat->fix_mac_speed =3D
                          ethqos_fix_mac_speed_usxgmii;
                  plat_dat->mac_finish =3D ethqos_mac_finish_serdes;
                  break;

Thanks
