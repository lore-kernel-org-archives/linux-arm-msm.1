Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517171;
	b=UzZV3iYsDXwGoH0+wnEM4KRSCWKhE7NZ5JQsGG514MQrZ/voAd6ueoWEr4ytglr9JfV2
	 CqPW3jXdb5xUey/o0uEhUjabDzdhLDDZyp51iBLg/yCt73fSVU/NzrQDzyzC3wh5hTl7T
	 DpHgWqsI+FbyWLGchnB7rUTuXuylyBjX3aviQhqkqDNioqRhwM5Y288yYmYDbflaX5xgT
	 b+cdpvUNyzhp8I5WhDRKAg4Yq+uj0NDWBBeCyDD/7D5B8bI13vc25T/r0i6CRTLmDwGKe
	 YUcA99QRLX4sCsChD5IvUrTTrIlh8271fPQA+TzXJl0vmn0mjv5hERyDqrHZHIN00nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517171;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pYHnj6hGsf9lXZV8V0BNtHzIy8aupUIIZ51LLHRrETo=;
	b=BK7AFtUaraTOqy4DF0Rgune/3nMuJBMIzvwdlr9l6+p8pcYbX3OF90NrqmGBDkz2LQbo
	 K/BfZ3uWJVLouSBdVkm+2J5TcwPLJ5xM0HSpqXmBIT/IfhHz5lGOESBP0WnrGGfH+ZFu/
	 WCsn++BXRQ3Yxfv+gVGXpOw6zjb6XHWShzrnIyP9yux3TYI3y+2wjv0+GXATBrHXTgkDQ
	 uKOouBuUnxLeMBx9Kc3gxNJ7FZNgUXYJob+lexlr6nShARLaiDHbk8V5K81SfWssmcTNm
	 WvlsahFCys6Yt0HRUPZjTSHQ9VW4GnfwMY8SGSiYKJKdfhH1g6Ngi1dVgj81ojOTZFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHgRIvt2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XtXKJ70a;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD22606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBD22606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHgRIvt2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XtXKJ70a
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQXSt3295429
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:19:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pYHnj6hGsf9lXZV8V0BNtHzI
	y8aupUIIZ51LLHRrETo=; b=YHgRIvt2jvLjJnrYRdtWmCUeegBBu96tldqYKI8n
	COUyFQ45oeYAJ3xR9bgi7bsSEPXEIXlO7N31r8cCcl8i3NcBuzRvAKVITm0/dTUn
	kMaIqz4yV406JopIIFTF9H1WrSZxL3QfmQXGXwN1fUQVc45MMle8cztkppTz8WIr
	H3vIzZwraGr9S3bZzOzJ8eerJGmyDQMxMhMWJ6oUwwjIJNI8Az9COi+wz/qE6Tsx
	NEqkuOxrodQXcDGdENKZA0tggVgxWu7gPBTU3olXl6QyFmE6kLZXkoULIby9YxD+
	sbBbu8DA7TradFZB8Y0Po+U2e3Sj30UC0+1E/ewqhaQN5A==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e4aab-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:19:29 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1c5cfb788so139734e0c.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797517169; x=1798121969; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pYHnj6hGsf9lXZV8V0BNtHzIy8aupUIIZ51LLHRrETo=;
        b=XtXKJ70aFFdaHuzQ0vpUghsrvF7meN/hC4FQf63lYgqsEN+kBnaqGWQCPeyPBj4TZK
         YA8r9WQeKRTNWDIQ05OOEqsA+a87KfeSW/qptu5LUu2PYGF8O704BTDxCphjJZOvWfQ5
         sR2FhfkW/FDZwQm17qynWnlQ10vK+EBg6HbKNevWgFSSKeU2UdSMVQcJ0C9w3Yh17QeE
         rQnpNIdpt5vJahPZZdaBaImlE/ovskQRIiN+M+aiw5j0gzwOY4RVAJZ8fw/u/T2B1UlN
         9FSPPqiDBqL3fZAJLTllQ0a1PjFqEDnW7sb29iY95pUhCEq/qF3HwAQt9MRev3s2Vqvi
         ziZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517169; x=1798121969;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pYHnj6hGsf9lXZV8V0BNtHzIy8aupUIIZ51LLHRrETo=;
        b=RhGfsbKnzWIXqL61IGFYx6CymoSTbxUs81Fso4mPIrvE8oOry4K3+oBVMSL8tu86HJ
         EVLxGKhiq0G39LlibV/qmr8o/ejmcK2MM0UEEGgsO87vE91Hrmqxp32X3k2+73qwQN+r
         cnKF9ax33XL3gWhkajc4TATRosiUWTgyDJKC+O4VzSbOhmh/S50JQjVnjdYwnJ1OQvzN
         caOVyWl8lo+p17S46vR7ohZndZnmOIbeffIrIDMTioXU1C7J7zs+tGt2zz7kMl8wX2Qv
         KChvfDcTSNhoslrNJXxqwo6hlN6Ypw3PuhBrdFvRh8kpbbR+6cVwveknBG/czGu4GN37
         e9IA==
X-Forwarded-Encrypted: i=1; AL+hErHGIvKYjokzoqEQcS9FOICRn3z4b7N3lrYD9e7AhqCXSrGJXfLtF2Mzn2NN0AAJ3GzM2za4GCn+GG66MfTr@vger.kernel.org
X-Gm-Message-State: AB4q+uHu9o8FYv3HzFVp7B8kDnpXeKex3PL6e+tGjvuDi0wLn8At/P3g
	6AbnC+tdd4K9QhE5rr8U0VDVG5dXDdnSIe5ux51EYc4o53zTCvyMDg6Wk6TgOWc0vo1V+8q4i9t
	nqZpVQBfi3cZTcLNR2qmKemgcEoAkyiOMJ/dyuJ0dSS9PFOBbZEGxbajQLP7jiziNFZog
X-Gm-Gg: AZFdTZdRkNqMp5uvp/OAOAA80PGAbg1di//LqnXlJGjkf6Jm1iR28KhfiP9Hz7AugTY
	gw1vUUwAmGDmfcYzHI2ISU6FSGlNcPPTRWyrlEhEb+mSC1B6g76d6WBOKZX5/SFax7imRIXqtBQ
	FuOQCkFB9q7jLiptPvTZ0YEqEd91DgYiWe9D/OabvLdG2fRZWlTxwz1e5X9nWuZLNvs++cX9KeF
	59vy8zwITFxwS/1aHwEdVn+C/l5AUBKu+nwAX+cpuF4DB7yhN+n667DJxRhrSx245PdNiOrosgf
	jeSEg/vB0F1xSy3/iVy5soFNXVADMxNm2kuwUE2wBBmSgyJdWYohlK7ghQHyG8DIJw5OOiULC0h
	dufMerPS8h1VJpg+k5lzb7SyemC9xVIQ8/PnB4OSYtV67u27ecsQhIOjsl95lirPBoec0HcYn3n
	bB
X-Received: by 2002:a05:6122:ec6:b0:5f0:145a:1b5d with SMTP id 71dfb90a1353d-5f1bfb7ff9cmr700472e0c.8.1797517168674;
        Thu, 17 Dec 2026 06:19:28 -0800 (PST)
X-Received: by 2002:a05:6122:ec6:b0:5f0:145a:1b5d with SMTP id 71dfb90a1353d-5f1bfb7ff9cmr700368e0c.8.1797517167959;
        Thu, 17 Dec 2026 06:19:27 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebec508575sm5106540f8f.5.2026.12.17.06.19.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:19:27 -0800 (PST)
Date: Thu, 17 Dec 2026 16:19:26 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 09/14] phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db
 property as documented
Message-ID: <ducick5xnecf3mqe26pb4po7smvqzli6br6dp725etviktdwwq@7tty3b4425k2>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-9-355309fd8af2@oss.qualcomm.com>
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
In-Reply-To: <20261215-msm8974-usb3-v2-9-355309fd8af2@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23ef71 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=NmraHmMJ8yLpe5Xe7oQA:9 a=CjuIK1q_8ugA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-GUID: MM0K8WvQDWj5iUz0yrKG7yFc-6aE_gT-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX563Y80p1UHRd
 XHJjA2E9zL4BoPRfkaj8SBCO/Q2hGnceH/GkLPO7APN6huBgtx39NbFjljS8ztjTDHUU+sgAjPB
 KxCj9rm2Kw0HCUL610686HMi7Dz6KSI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfXyOkJkVVxlWSU
 GCIfQqf5I2IW7PpPXp1p0zSlpgiIqrmwQLi9I4LXtnMCF7OravHgOJzGRJPH2yKMJEXMg3s4iZz
 iug0PZi308Sp3DY+a4U2DSyuXnlLuiEwh7QnYdcpbnFh0yS/yRAzHACtx4rUo3XQGgA7ShAodKY
 hRfd28e8eLg9x5/fedsp4+E53fvTHUss8KLY/He9ynwEz8SkXOaiJ/obFKXDyE8DteSjttsuFBT
 1/Nl6Ihpbvgfks6Nr/ZjjuQA4bAa5Vz5f4txeOqu4KE/WfxwKB17oJ41ctYJ1PyhGOTJXfIXF/S
 UKuyNudd+Zc1H4jnQX6KSBX0k8BRbg57SGbBfWfrwohJWLWBAJI6smAI1P31SIhbbnEtgHg2yyY
 LP7ub+eacVpYbB9WeKW1t3htRl8t2gC4uVDkdwHoSXW1xZbzuBiRWnjuL0w14pfmYK4KhX8bfnR
 3pGq4pQCon2J47vswcQ==
X-Proofpoint-ORIG-GUID: MM0K8WvQDWj5iUz0yrKG7yFc-6aE_gT-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170056

On 26-12-15 19:14:47, Dmitry Baryshkov wrote:
> The driver reads the transmit de-emphasis override from
> qcom,tx-deamp_3_5db while the binding documents qcom,tx-deamp-3_5db,
> so a device tree following the binding is silently ignored and the
> default is used instead.
> 
> Parse the property under its documented name, falling back to the
> undocumented spelling, which existing IPQ8064 device trees use.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

It was hard to spot the "_" vs "-" even in the commit message.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
