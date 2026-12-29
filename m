Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546123;
	b=h9dc21gJz18q8Mc/diwEpO4LU+ooCLop6KT+lzTcJiLPq3adHkwx/fxMEOoE6zLqXhWd
	 C5yQQ+G/eu0pHNkw9x52mPLikT3U9d47EcWuakKE+/n0izWxwdHq0jiFsnwC+ZQay74Gv
	 Q31w/SgMhnUrk6UPB7tNIRQ4APJ1vyNoxrkesNSwdf1OTRgq+8OB/+aNcrBG+sSCcsLF6
	 oudPCWk0pAQXva2La0JdqdIND7/ywDsNdHleUeBjNZLl/veVHGay3siBKMSZT4hMc3jFS
	 5ABRJwSC1tITNFb7CVOL4P9e0zsPB80+HlQgAdibhzJRa4GRXD3zBlbobZVaFurX5dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UjSi2GWULGzNVoaXJWT8+4xXlC6blsF3eXHK6DP3sJE=;
	b=i/bwPWT7jvw8d00P+JBde9AlOj7oLBxresWu12GFNTaErMe3szcx5HjEGVdU07V0/Em5
	 XIn2VVFzVmunf0nvbGgZDuMeX3IZT8G2QrYU3sEPu6lgIwx+Cq7ynvtq/xPwIq+nuNeFh
	 j8DQ4E9dmiWprod5RyQTSUZpadsPS8r7+qMgUcgfnI7nz0HQMnmqZOQfHRSBgKtnUK7Zz
	 yUIgt5A/4UZc9KPSgVfgJVAutPwza5dkMDIW8svgVFFfUNAKtS3kTfPZFRsXhkJMT3Bpt
	 /yrbJulFfRjVR+41ckrCFZ+rDaKOFf7Y7Z98WvMSxJjLbZsl/KEmUS4/azQPi3DNbvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMcDdPAj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KS1ukZEr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A76606A330
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A76606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMcDdPAj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KS1ukZEr
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkWb72931377
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:08:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UjSi2GWULGzNVoaXJWT8+4xXlC6blsF3eXHK6DP3sJE=; b=lMcDdPAju+Hp1c3x
	N52NfzGZKBGKhzmiNRW0M9LOicpRvJbVz/1elP56B/UK6D0KF6UU5lKyy8FWzcQA
	cpQ1HJcyrBSt1UBs8EhK3Ih3AOClafTyDmL7GIL4ikTdTlGU6XojF7hFCXHbhPH9
	Cd396RwMRsdp6OemLuDY4DS0V21tjmR6aiFVbeMeuOV7sR2IX/5fPPV7vvFN5wTD
	1pT+9jLKxt70HB4Uyw2msUrCWJCLVL8hUPiUvv7NEs+xQJW3RiVy/mFtLL4I2NGX
	XLXwJg6BL1pCDpOpiHMOXtHpradQSmLFi2Pz9KRlOU4JSXTLuW81J3lDzTInhPcJ
	GEq6wg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qj8sy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:08:42 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f250928625so6184468b3a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 04:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798546121; x=1799150921; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UjSi2GWULGzNVoaXJWT8+4xXlC6blsF3eXHK6DP3sJE=;
        b=KS1ukZErz2XL/pPUjMc//SHF6MH/xIeTZ/t0Vc/I6gL4LkxJynXSZ3Z1HGxvwTVNJZ
         osXKaCvURK2pDJf46n/423FTYdK0mVJJoi6FRQaufEFloI4ZiD8w5bjyCIYPq9D/CjJK
         5Zw35YdDR/Lg1GQhohTplm08AibVNLkAIUzTgtQx+YySbZRH6QGZgkw6zFymx6lQLYDK
         tt8B3TW2GeVOVHAGfXI1OKBiyQoZVIFBBG+Q/m9MbmROa027Rk/6GAZSdCWK2+oXg3v5
         +Smqf2bM+jMzAG6NbgfJp3SNmBiFfmsR50K+W0OKnFhO1iliqEYSIWqlkpHVCR9MqbBZ
         qjgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546121; x=1799150921;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UjSi2GWULGzNVoaXJWT8+4xXlC6blsF3eXHK6DP3sJE=;
        b=AOzD/KjHXIME7qYKVnSe396fJwRlXje0G0vIt+Uw2zv8daFUpLKAWIcI0pzNHhAIiG
         50gL3SgnqsVia0766/O+k0T//yNSaonVwtfgTTwAnxOY9mfQNs+ce+8NPxG1a9izhzoM
         kmD20CWT26Dur/otQZkasMZQEjfs9pct241bnLtTWP2gd5L84B1WSo96KLljnUjxaVl2
         xbUk3c1hRJMrzXTastLInLwyqgssYjhGXcXBOhdM+zuUC0FJn3WogNbzM9oCVu12Yf/Z
         cVf+sw5EZnFatvLfSy12kq16nHVG06DgQkv4mjhFvS/PuDDWX+pS6pG3BrqqBjMyNBCb
         VXGQ==
X-Forwarded-Encrypted: i=1; AL+hErHBY5kHVk9xIDksMZByQMkeRMFHjr26EOcgVq9NB0V8dD28gdU6fjGgBwy1x4334VWfNAdGjpt5CyaMg1uE@vger.kernel.org
X-Gm-Message-State: AB4q+uHm8ihNCMd1WifHubzU8yzFoVZKJJr6gm+SCtpIZCZq5pG5vKzg
	55InMeBt1IEmjA5NnRtBUc0LwvUCwO7EDiE45KaJ7YXGur4Gop6mcyqpUw7HQVgPM4gByb+6WsE
	yM267gO9Ju8Y7s04QoHgPNmciXqpPuGw+qXElrTmlTP3V/uSWtAxcjfsAVORDpfUr3JY5
X-Gm-Gg: AZFdTZcCDFdiMrb9e+msU6UJ/Z55RHB1fty+O7cwXKJkdVUFk3XJtnPfLCy97WHWMVb
	BJux3QdgWhSSYYRnUzmqN3z7dN9/KxWb7aDP1KRUTa6hgR9446in1YIdcqHxQbHZshmX/2VfN5i
	mKuH8juWTg1rbWvZskrgFsYpEssRAP1VWyTq66R/xn0LSnWgru/71/neViSmgC1zdvAOx7wC7El
	ngEqEuyE/XqZTtiKckjcSwKTNBk54cYZLOCGII1MR/QBFwKBvUyCgN0uEecNHnrsME0n0u++Faa
	eadREERj3bb4Gdn8U+kpf7U+VMUSfWRSOv7ZCAK9TNp8cxA32tzreuURws+mJJVLvzoHUzs/O3f
	asdeBvgkJjq6edBA3YLtEqFqQ9NB3pMMtKRPqxb6DwzOPJSr9P4QzZb38o6tWVvQ3VrzT0wyoa1
	gxXblJ/akf/lXvgQ==
X-Received: by 2002:a17:90b:1847:b0:3bb:6577:5ab with SMTP id 98e67ed59e1d1-3bbbb438d7dmr17806433a91.20.1798546121322;
        Tue, 29 Dec 2026 04:08:41 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3bb:6577:5ab with SMTP id 98e67ed59e1d1-3bbbb438d7dmr17806411a91.20.1798546120861;
        Tue, 29 Dec 2026 04:08:40 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb8c08bab0sm27092087a91.3.2026.12.29.04.08.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:08:40 -0800 (PST)
Date: Tue, 29 Dec 2026 17:38:32 +0530
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
To: Adine Vikash <hello@adinetech.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 7/7] mfd: qcom-pm8008: Tolerate missing interrupt
Message-ID: <j5tiepuuriqtwjuqqtjk3lhevkxmrw74acrsay55rusn2ukv6d@kkcge2xmdcmr>
References: <20261218-pm8010_i2c_support-v9-7-d2559081e265@oss.qualcomm.com>
 <20261228131825.26162-1-hello@adinetech.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261228131825.26162-1-hello@adinetech.com>
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b33a2ca cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=BGDOunw4AAAA:8 a=cAZxvivzNSbeYRfRGcEA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=Qvf6fRXNrUag_2cH1x3C:22
X-Proofpoint-ORIG-GUID: IFl29swi_awcgJT3IdCprmxEAfwRWlnw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0OCBTYWx0ZWRfX64960VwJeECC
 MYKV2ITtqeuFV/HBIuZnuGRd+IrCU2Cj19uu1mmcYioP6XqestX9zJ1e5Iqx4xy9ptBx1hisOVS
 PHKEcYWINFe0n4UxD4NZRaoyq/cMV1ockh3sFzOzxn9xqQ+Au1y2fPJ/8xP3GA+2xB4d+ElaA2R
 V8kcCDa1HYTW/ePqdYsEtUuXnNxuPKVt7/zhiPTYKz+odzKaPMsjZZhMZ972Qrrp5oWGicWWeQG
 bZXcitBHdw1nd9KsPTtKRVtNJlttIGl0rQVZD92ZX7WTZMW59bzYFCHHWGu/vw/7Ed1XF1lmyp1
 fZ8dqt8KLMhb6KQ8ZUTajkPSeDPwD3k66V++Mk5bbS5O3E3nb3FHZN1rUHLGxBXmewfQr/HQUOJ
 atzHMKtFpaGM0lSdPVO0WBEgFnRi8HD6yAT6J/Jp4mDeIRn+nLeH1Xv0s01AtfroUVh6jqUO4pp
 ghwQ3B0/My2GeKcTSiQ==
X-Proofpoint-GUID: IFl29swi_awcgJT3IdCprmxEAfwRWlnw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0OCBTYWx0ZWRfXwqKQ8DRcTd2r
 aN991djkoLzPOPav4uUs27gq8Vzk0+Osc8Yk7JcdjuPL56vQBtX0tUd4VqWFtb6YLayRQ3THw4i
 DgOsorC/th2HhpucwlteKV25nhpSxyI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290048

On Mon, Dec 28, 2026 at 06:48:25PM +0530, Adine Vikash wrote:
> On Fri, Dec 18, 2026 at 05:14:06PM +0530, Kamal Wadhwa wrote:
> > From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> >
> > PM8010 is often wired up with the interrupt pin tied to ground. Only
> > register the IRQ infrastructure if we have a parent irq.
> >
> > When there is no parent IRQ, also skip adding the qpnp-temp-alarm MFD
> > cell and its IRQ resource, since that cell depends on the IRQ domain
> > created by pm8008_irq_config().
> 
> Just adding a data point from PM8008 hardware as well: the Realme 8 Pro
> (RMX3081 / SM7125) wires a PM8008 solely for its camera sensor LDOs with
> no interrupt line connected, and hits the exact same probe failure
> without this change.

Thanks Adine for the independent real-hardware confirmation (Realme 8 Pro /
RMX3081, plain PM8008, no IRQ line) — good supporting evidence this patch's
approach works beyond just the PM8010 case this series targets.

> 
> I have been running an equivalent regulator-only no-IRQ fallback on
> 6.14.7 on RMX3081 (registering only the pm8008-regulator cell when no
> IRQ is present), and this patch handles the TYPE_PM8008 path cleanly as
> well via pm8008_no_irq_cells and regmap_irq_get_domain(NULL) returning
> NULL.
> 
> (Minor note for completeness: on TYPE_PM8008, pm8008_no_irq_cells also omits
> pm8008-gpio in addition to qpnp-temp-alarm, which matches skipping the IRQ
> domain.)

There's no pm8008-gpio MFD cell in this driver right now — GPIO support was
dropped in already-merged commit 4a1d9b4fa4d9 ("Drop GPIO support")

> 
> Reviewed-by: Adine Vikash <hello@adinetech.com>

thanks for this!

Regards, Kamal

