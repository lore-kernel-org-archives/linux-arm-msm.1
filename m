Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572034;
	b=JBF2rA93TOeapXWwaEAlrMht0i/k/7Vzl7QsU+fwLLFk3NKKFHCeen5dJmJ7guKeGdhO
	 c+V1pNzGU7Nm8hfgobRomDC+SPfW1hwSNNmJDPBL1MQATPuFbxptedWDmIhZigZVI/5op
	 WMiAyKg8zezeQ1cBJ9UZAZSEX4GhK5jqY8G8xtZqPC+pZInr7UHL9U+Vlkxvj9z01fXH6
	 m/gKdS2zrfy0cqJX9Nh53rPWEpWu/LkgedIp9Nt5AMDuwfBoNu6Yjs0Drjx5fEHndOIrC
	 ozLIvJhLTFi+/PTLHyzyzWL9qj/CZxhtXCu+rUR7S+mVKEBsnZTRZ/guqyQPT8ksf7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572034;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ucl85L/HX29rzREYZCIQcaGArf5SNUZPcygmFKNOqFU=;
	b=JZ58n+VQb7RjjcDKInyA1ptVC9O7DSpaLkR8lJrq10MzfjhFvAFJjYI1xY/SCSe8xcH9
	 6QdD7j/BRZ67NEDBsg56aRoDhbMvkTKIoclYef6NR8qWLGXZlXQaO+K9INZnS7Uo797l2
	 HFChhvhdggGEDl6GlpwuoEIGaZcbX8LersUOZOfHTIqI6QVyMt4QJptMctCPQC8xYL3q7
	 LfnlrMyntRsI2RhHx5KXhxESgyeN9TtxvvNrPK369KmLGmu8V/Ix5DZdIjAwxhqZ8V03y
	 V7K+3gR9uXc/i1+KfGPgeIxzp4j97/aQjd/tJG+3nBJnZElNh+QWU6k2eJJv2bzCN2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eXSo7TlM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cfKwJVe0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26BC606A32C
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B26BC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eXSo7TlM;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cfKwJVe0
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI4A3XN3608410
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:33:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Ucl85L/HX29rzREYZCIQcaGA
	rf5SNUZPcygmFKNOqFU=; b=eXSo7TlMR1XOc0wlS96/Gtj/5ozNBereLvshBYjj
	8raL0TtMhEJqRC8XFUEH9xTPpk0T57wfeGavPPITt9u5IxB/inG7Iv9cT1uksVfa
	F0MB5HUrQRDW10MtshDD4g6KDETD4h7msoelm+kAr8NRHHpWtASN7qbAjj9jVNLU
	qUFimUKyXcADIQEnQNXp/+hcHGX1vqx3w8s2ZCCTILyVRAzBGm1l/MDwwVw/lnQ4
	JqLMhkbEIE2TPU6bN1O9QZ63/rGrVYjIJSVsnvugRteio1c9ESSXQKEarxulPQGu
	M2bdG0BTrok/rEGC71V9RT3pxEq7vSJsYZEwkJ1LJ915tw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp88u4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:33:52 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b99151950fso462760a91.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 21:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797572032; x=1798176832; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ucl85L/HX29rzREYZCIQcaGArf5SNUZPcygmFKNOqFU=;
        b=cfKwJVe08tUHGzgN92S8nZW5Np5QQpoiMuL7GXGV8euS4WpjUDAdLZUnfNSqBeBVUj
         KJGJvA+fpzCheL8Uw+4g47MoEGmSiN8qbyrhVTBnXWugHARtnYQs02ssL9IAra4tcnup
         NRXUARRsE1VhFsOi8KtEhj1e/kNIx13JIzZz3R8cmq2b11i7HmsiSzCGZC7cv0FGTjG/
         qGkjXqVBaeDMeG6zqqP0JNHV7GZsbBxUMYrmdJICxbKWmVsJ9PNr67jC7iwcBLaceKFq
         H68FlO0BpRBoaM080721+SuWgn9X7bWmHYar+A3vOnNSe00YP3FqzHJvzPkTp5CK1sya
         9DHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572032; x=1798176832;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ucl85L/HX29rzREYZCIQcaGArf5SNUZPcygmFKNOqFU=;
        b=vPn3XL/ibOh24M4USUWNw2UnksKELa33BkJ/XqkcEEZn4vXn7iCixtY+jMEv/XS1BO
         2TeIJuO9FBPEobS7NrM3NtxkN+Qi8UIt9IS20XgdJjmyYbxMFfQ1h7atnUE9cAf+JpvK
         RPG0lZlixs8JFEV5gtNvEm9Hz6EjdMZdhpQ1+AjtPR28gEsC4wyzV53xnx7kyQh9oMxV
         mHLCuA0xJOdRU89BVhX1C6Z3RKkbUaEb4fo+4WXGkLvMV44sqlFI1WZ7OwrYZgSFXv6z
         HutAXb78+CukxzqprCcOS6CVk0NIOrdQJ8wSWaKSBItuS23GF7Lf3tlcfnlVKpmFgujP
         X3VA==
X-Forwarded-Encrypted: i=1; AL+hErFKUvh82WRFMDjmwNGJA8ocl2XjL2LzZkv/a9aJc0IyPPLfV6gI4fRH31eBGtbqo9TtAc9ZppLWtNcu3b43@vger.kernel.org
X-Gm-Message-State: AB4q+uFsBFIPxEmsY6eKZZhDVMjbXDT3p2siH5DJvDbK/w40316sHoiY
	VqtlSZxKYHrNsYynmcf7054xetRs13SXcmMefx6KjYFZXlOdhgeuAfMREWEca9jr/UFJZA6HkFW
	Zu7Q1Mg8aBQbx0bXuTlYGjWOhqj4CqToeUvHWQW6lXLsszapybN4Se2YMFX+KRjImEu5d
X-Gm-Gg: AZFdTZeQM0xuBQ8UwFYd73+HyIfJ3Ehw06Zna2E3X2EJrzQxUuwqtwB8iJcaszjj6ma
	AxuzBK8ehld3e4RZObuyYmq2rU95F3GiwPRYZg8Qjr5q0NSREL01IeTc0V1+G5ugvnhfOPlwaaV
	EHQ6CKZ/tFSalC+5/sCLLkEucYs/7l/0OIZlyqVfS9F58xU5cmRf9RmLnqdXkQ+/4w+dkaalpmJ
	zaDNP6AnmWazKPP7EgKY2q/GT5/PsgK78J5O+tYAZQF+rfokewZadwfLtVt6sGMjEG1pooYCzMx
	oDRPu3XRc004yapctyqks7XkAa1NwTaBrHfiwoxpFdVUZHNa9TQqv+YKZcCs3+ojNhZ0MPks5Fj
	EV3v4sg2InuGambk8vK5iQVbKTa5s+Ehjm3Ytv19x7woreDknXAdUKzAGbX2LFWdPywYpmerenH
	RMH/BswkQ5B9ZU4MIRfKYIpAVskw==
X-Received: by 2002:a17:90b:1b05:b0:3b9:582d:f5a7 with SMTP id 98e67ed59e1d1-3b98f673658mr975871a91.17.1797572032166;
        Thu, 17 Dec 2026 21:33:52 -0800 (PST)
X-Received: by 2002:a17:90b:1b05:b0:3b9:582d:f5a7 with SMTP id 98e67ed59e1d1-3b98f673658mr975842a91.17.1797572031728;
        Thu, 17 Dec 2026 21:33:51 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e13sm19016888a91.5.2026.12.17.21.33.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:33:51 -0800 (PST)
Date: Fri, 18 Dec 2026 13:33:45 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] arm64: dts: qcom: nord-rrd: Add lite variant for
 "AD" SKUs
Message-ID: <ayTFucM9KrJfHydr@QCOM-aGQu4IUr3Y>
References: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
 <94a186ba-748e-4956-b60d-fc0c552148f5@kernel.org>
 <ayJj2uBsgEmGMKYB@QCOM-aGQu4IUr3Y>
 <6cd551a6-080f-42f8-950f-19076a405585@kernel.org>
 <ayKA_1-zCMHNL8PP@QCOM-aGQu4IUr3Y>
 <ayP3NfYn3FkaBLPr@zenbook>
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
In-Reply-To: <ayP3NfYn3FkaBLPr@zenbook>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMSBTYWx0ZWRfX1bCZViH10uf2
 srK09nCjLWxCpM8dCtqNbMeJA1ysSsxMeIxk7aPikc82OiSoQ18LW1eCaGa+Pmau9z/XYElMUjI
 dFfVyTVT0Vzl0qF+7745topqMf7nrWU=
X-Proofpoint-GUID: I6Cz1YWO5SKFMgyJ1AM7axS2lfs_F1dY
X-Proofpoint-ORIG-GUID: I6Cz1YWO5SKFMgyJ1AM7axS2lfs_F1dY
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24c5c0 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=Ra8Ds1THeF0rhu1OL00A:9 a=CjuIK1q_8ugA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMSBTYWx0ZWRfX1K+c45maHDXT
 aM4hW5DL0fU8qlVJ1N6f3qJHZjtJu/tK7Usl1BJDyvGSd72OprcRdKV1yEF1KlMG1CHJkS6zARG
 QBM8rlf4fwYYe3c/0k4PaBaRsZdme9FtofRxjC1QATg7jQWtXKul8VMppol09rG4WAFBkwrzO3p
 dIvjwMchT2ZZ0qg6P0KDxg+/qLQD6CBlKfRi0zbIXZDiZYCHedJtOlahVSGS/7Fax9P4w8aKnzP
 5TnCbmqDzwE6y+4Dnu+H00w0qxVFCm85EmJG0PcPApQv08lAaSQ17TzsbEYq4LopXnXvTgUAxuT
 4517mYFlOSYKsj3AUlA5KHix/G3U0HJDBsfr1kqRxZmb4TD8mYnMxHKN3lqwwVnpdok5o99gLR+
 O4OQ+xcAL2tM3qjZsmEZtqgcQCZSQ3hTypwaTG95epgCn9k38s1zDsJI2gF50geYZ3PMNTdCBj4
 PRwkmfMF3vyfSZR8rcg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180021

Add Dmitry.

On Thu, Dec 17, 2026 at 08:53:36AM -0600, Bjorn Andersson wrote:
> On Wed, Dec 16, 2026 at 08:15:59PM +0800, Shawn Guo wrote:
> > On Wed, Dec 16, 2026 at 11:43:10AM +0100, Krzysztof Kozlowski wrote:
> > > On 16/12/2026 11:11, Shawn Guo wrote:
> > > > On Wed, Dec 16, 2026 at 09:34:28AM +0100, Krzysztof Kozlowski wrote:
> > > >> On 11/12/2026 08:43, Shawn Guo wrote:
> > > >>> +/dts-v1/;
> > > >>> +/plugin/;
> > > >>> +
> > > >>> +&remoteproc_adsp {
> > > >>> +	iommus = <&apps_smmu_0 0x09e0 0x0>;
> > > >>> +};
> > > >>> +
> > > >>> +&remoteproc_cdsp0 {
> > > >>> +	iommus = <&apps_smmu_2 0x0360 0x0>;
> > > >>> +};
> > > >>> +
> > > >>> +&remoteproc_cdsp1 {
> > > >>> +	iommus = <&apps_smmu_2 0x0760 0x0>;
> > > >>> +};
> > > >>
> > > >> I don't understand what does this overlay represent.
> > > > 
> > > > To boot Linux at EL2 on SKU-AA (full version), we apply nord-el2.dtso
> > > > to add SMMU mapping for those remoteprocs. To do the same boot on SKU-AD,
> > > > we cannot apply this full version overlay but a reduced one with SMMU
> > > > mapping for remoteprocs present on SKU-AD only.
> > > > 
> > > 
> > > Ah, my bad, I missed the el2 suffix. It's obvious now, but then
> > > follow-up, why can't we apply existing Nord overlay?
> > 
> > Because the existing overlay has fragments that target device nodes
> > which have been deleted by SKU-AD DTSI, e.g. cdsp2/3.
> 
> Is there any particular reason for deleting the nodes, rather than just
> disabling them?

Not a technical one. I deleted them because I agreed with Dmitry that
the DT should describe only the blocks that exist on the SoC. But it
comes with a cost: everything referencing the deleted nodes has to be
deleted as well, and overlays touching them, like nord-el2.dtso, no
longer apply. So I'm open to disabling the nodes instead, which also
lets us drop the separate EL2 overlay.

I also just found that RIDE boards are shipping with the AD part too.
With a per-SKU DTSI disabling the nodes, we will have the following
DTS/DTSI files for Nord:

  nord.dtsi
  nord-sku-ad.dtsi (new)
  nord-el2.dtso
  nord-embedded.dtsi
    nord-ride-embedded.dts
    nord-sku-ad-ride-embedded.dts (new)
    nord-rrd.dts
    nord-sku-ad-rrd.dts (new)
  nord-gearvm.dtsi
    nord-ride.dts
    nord-sku-ad-ride.dts (new)

And these DTBs:

  DTB:                                      Built from:
  nord-ride.dtb                             nord-ride.dts
  nord-ride-embedded.dtb                    nord-ride-embedded.dts
  nord-ride-embedded-el2.dtb                nord-ride-embedded.dtb + nord-el2.dtbo
  nord-rrd.dtb                              nord-rrd.dts
  nord-rrd-el2.dtb                          nord-rrd.dtb + nord-el2.dtbo
  nord-sku-ad-ride.dtb (new)                nord-sku-ad-ride.dts
  nord-sku-ad-ride-embedded.dtb (new)       nord-sku-ad-ride-embedded.dts
  nord-sku-ad-ride-embedded-el2.dtb (new)   nord-sku-ad-ride-embedded.dtb + nord-el2.dtbo
  nord-sku-ad-rrd.dtb (new)                 nord-sku-ad-rrd.dts
  nord-sku-ad-rrd-el2.dtb (new)             nord-sku-ad-rrd.dtb + nord-el2.dtbo

If there are no objections, I will send v2 with this.

Shawn
