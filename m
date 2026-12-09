Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801968;
	b=1YFJx1N45HGPxfMm8dLJUJR0uhuZ8CHFqY2Qe0oqqwDU4z+yYbDSG2ZnOIjS9eFlDnem
	 Dk8uJpW/YhvUHwRrhieEgk8fTygaL02/bdslFQFzh92IxAmkn3xa4B2NEmDZDg6NThtnx
	 FH05D4zQlBNk//KKPERP+eYdIY3HKCDtNnsAoE1VsqYWJwarmbB91CwK+XH5u+qjPvbLb
	 Zms1QOviOf6pxuS80xnymT5tTi7ViBuPwOeaXMOVwtbCX17vjudZl1iinFFZE+OWUwun6
	 hXsNnqc/Sl/vhzRU/XhwiAS5rt8ehCFbYChhgRhKGXLFinq4sKEuuwbMvf0J4IDdwfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801968;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zDBBx1oFh5MdEGE1DIH+8TqYvVFxAcgTngBIGUPXxsA=;
	b=O/dy7v8uXVT52xhXeh2FE6wlxpbGU/+csXEVxCAg6KsqiTiiiVFCoSsZ3Gt+W6oYFyhq
	 7UXuTV6c4EhIvJYjGIPYGll/RXfVMZz6HoRlbxvW9KUCdwOSNzCfqsVsdfC2Db8HSJ9Mx
	 nIkyTrdVjv5C3tCsVLnY/dhfiVitayyH5YmLo+59hXbzMYM0NXd0PrDpc0h3CLHtzWg2N
	 sDBnRA7yvf1OFbCIxOvidNo5xxHuFt2S5HIsPxs0hbhfX4+FVZG1u1yhXgVUOdY2RFocx
	 /4dCbaxcCd/hlDHunjx50StdOpmVuzTkEb0fa3UxG9Y4KSxbuaecQZGyrZE2XM1HDPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RODZYTWe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QsW4CtqM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A0DE606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 07:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A0DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RODZYTWe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QsW4CtqM
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aZsV709104
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 07:39:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zDBBx1oFh5MdEGE1DIH+8TqY
	vVFxAcgTngBIGUPXxsA=; b=RODZYTWeAPS7woSUnhlc2jrQik2KhM+827Xat73S
	st6y7VCgfQ8W0T8eXlAmdjqv/M73NMUCvi3gpEOyGjXCYAFRbbeSYRRhjJryhcmb
	kqoWq6Rx4Cnt9CKDrDfkxKBiE0Qlrc6GlyR3TgapGDKCg1vdzl6dKaQ4V/dFDZ0J
	o1x7UTgLNkvhPmgdml2HTzwB4m4kZZKCCKEpeaDggDJlKdEMP1aQTf9/NNGEC92U
	djobHZJ0iGOT3yCLS7MxpB+JFjcfK/K2Fjaz/DGDEMrsmGLDUNFURlvmPg9YY4qC
	vXZzUG+X7XGxctsHuZ///wTMRh2flX/5qe7JEqg/2hhF7g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh926y0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 07:39:26 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4cd0f130bso140765a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 23:39:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796801965; x=1797406765; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zDBBx1oFh5MdEGE1DIH+8TqYvVFxAcgTngBIGUPXxsA=;
        b=QsW4CtqMEkZ6NtlNrbOXgAuTDMwouQtOltHmc+9P00gVA2T5m3BwgLZfSL1IGbMAH9
         8nKNELNrliwg2BnCvV3zi82ijDKegsmHCeCUxj9O0KijPkd+g73KeJBVjb0hDVcq9IIb
         IT3yFOINthtuR4yKcaX5xixmwHHXJn+7OhVvs9x7gqvgxfLHepLGKR61GuFXECL+9Uzx
         nt5VB6T5pkpwdpxAcpnLElfjTZHf4cBTrOql2uMM1m+zZN/hTCdVN+WZCi+2GI3010p7
         5VWS9VFxFDrEq3L+DItGRAVQaXI7FTK7XaB6p3pHutFMipAhJzsEFzOYq6PJEmkddIZY
         USOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801965; x=1797406765;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zDBBx1oFh5MdEGE1DIH+8TqYvVFxAcgTngBIGUPXxsA=;
        b=u9+mtKgwp90xf4hGZHgpBhdveFLRznk7UCw4reIXvboCxbxmaiPfGQcMCg1kksA3Lq
         ZGomTXKziArTv0bLA90oeBVwVnifXktqKDKmVw8tfnrpi+/f2o54XI/O4wXjEZlxJSni
         oeRcmDz4aJ+4XnyAISkcyZ/T5PTi6ZnOwMsHoaoQ9aDSQgSj/2feurCWt4KduBo3yMlD
         9oPqPEgJdJhflhEoXOFuRWdQBKTEBrpxnQEWffXBhXiZjvoQpJ/gltRrmxRyOW7CkbWC
         tbYF8UdRyJ76QNCXvmQafLTInr9C2obbk5HHIzmoh+rFf4YizSVTsS6v/3ZPQN9PznoM
         YT/A==
X-Forwarded-Encrypted: i=1; AL+hErHklB2x3zBfVTRJhhjMonnB8LPEmL4xT4aoifELhLp6wkbg8390+3bME0xrxLQF6JiktQ0dyAt89OayWB2P@vger.kernel.org
X-Gm-Message-State: AB4q+uEkRO0gFsXOtt/I01iEpzHChih/TwAAioQjvGktU90DO+5OCD9d
	U/0hdGNINj18aGkbbknNWZFDh9oTvH6MeGBHG3agUtaRrzzsYKyGWWwAu7K/d+00fO4Aytd5ACA
	EPJIQI1MzrI+RvI+z/2nt8NL9jZiUGh9QpN7cnRxalIxI4btaTj9GH8Qyltd/US3XHJJl
X-Gm-Gg: AZFdTZfX4WTIfqSooTOX0HAyuG+CsAdtvDT1yE8D5ZBzZJysqU/XXRuTAcZhuP9jMLK
	PjWbsgP9RU2Px2TRaHRvx1AbpEXjl3jDKZ6smFryeLaEtc9i9gK4riIy519hkVACQilkvB6ED1+
	e+3U23RpZRku+G+VogCa1XGvJNL14Xp6/+6RoTChtdgj8SWXxcqjfCehhvMsrdzNRHPdojZ0faE
	s+r3CTdLs8CtS1RVrSd43tgiIE4IX8qN2a1foHciToZN7x8FJ6n0YoK/9REKAMw48tfrLDzmq1i
	R24JS2hMJeiJ4bZOCNj11UMw3UB1rRsahh9anFYPHfBY/71HkOUKf/Q4653KMoByqwsC7zM/C2p
	6J3mOzmdXBQLs6JAIlH6fdVkgvvT7ScLlOHUWmH2B1d/0+QsYZDVdh1sb+R4Pe5gAGSYebNNkd3
	cmGKwDTPlz1mIh3z3SgwQFqNR9mmH+7owZTTCyPKOpU8NEbsmokwzOInFkFsQdoUozAB1aSWQ4a
	KA+0hc3xgJDesDVCXrBpWYTQ/me
X-Received: by 2002:a17:90a:d00f:b0:3a7:a463:54bb with SMTP id 98e67ed59e1d1-3b880e10bbdmr1148428a91.5.1796801965389;
        Tue, 08 Dec 2026 23:39:25 -0800 (PST)
X-Received: by 2002:a17:90a:d00f:b0:3a7:a463:54bb with SMTP id 98e67ed59e1d1-3b880e10bbdmr1148378a91.5.1796801964843;
        Tue, 08 Dec 2026 23:39:24 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb7aed4esm1130343b3a.24.2026.12.08.23.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:39:24 -0800 (PST)
Date: Wed, 9 Dec 2026 13:09:17 +0530
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: eliza-evk: Enable DisplayPort
 over USB Type-C
Message-ID: <axkFpUgd572YC1ER@hu-vishsain-blr.qualcomm.com>
References: <20261127-eliza_evk_display-v2-0-e4223634aa2c@oss.qualcomm.com>
 <20261127-eliza_evk_display-v2-1-e4223634aa2c@oss.qualcomm.com>
 <c7f3f408-dac6-400b-b669-327257c2db37@kernel.org>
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
In-Reply-To: <c7f3f408-dac6-400b-b669-327257c2db37@kernel.org>
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b1905ae cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cHfECuqq727meM8hbzYA:9 a=CjuIK1q_8ugA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNyBTYWx0ZWRfX5GQxBt22qPMY
 tTCrOQ1F3UFeCAIdvIv75eXmImCK0yUZtMY2cppkaI4vawALEGFmbUuyusjhMPprRC+33nZ+/q3
 YNAE5BmYGsRcETLxWSDbMzV5pHyGz15QyTdBleS2D+uxVQzvBaHlPMBCNBQsFW4y+kQidC9d8cM
 QCD+0c8l0MiQyImxa7oGsqYT2TnMxbPgJcX6f+Q561dJlgijKeICOENUOY5Ew4LslSSg9xtK/bU
 TQoHC477a3hOR3pL6rG1Otdz4P6uYD3HmjiEXFjkRvmuvzwsh1MSNKI/PLjYheClG0Z1AAZc99w
 +cAayJkjZcQoHlhMo6cXRO1csjR6wa8tmyq5ZSYLD0aXIFaHUloavKq2CbPPoNkTIsBo27bbLEI
 yqUSA9mH2Ur1AQIiLRQFbH+hYki+bfER/+1J0qTl2L7ne4WdeS5WGZwIxqXryUSup/O+P/EWJr5
 siQaHZCEVx2gEDGl0RA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNyBTYWx0ZWRfX/Yh5jDa7J6r2
 xKaRC6wk7dQdTIJCgVZzQQOE+krmA0lFpJlk/B8VQiKk7MkDYBNCHP8IlWamTnyuFYav0vpTHzh
 tYwdbpPMHExAKtSUjv9wiwPbEbCYdbc=
X-Proofpoint-ORIG-GUID: dAKYYQXySP0UpQXDWojfL4EM1iNifVeS
X-Proofpoint-GUID: dAKYYQXySP0UpQXDWojfL4EM1iNifVeS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090027

On Sun, Nov 29, 2026 at 10:10:42AM +0100, Krzysztof Kozlowski wrote:
> On 27/11/2026 06:23, Vishnu Saini wrote:
> > The EVK routes DP0 to a USB Type-C connector driven by pmic_glink.
> > Enable MDSS and DP0, and describe the SBU path needed for DP alt mode.
> > 
> > An onsemi FSUSB43L10X on the EVK board routes the DP AUX pair to the
> > connector. Model it as a gpio-sbu-mux, with enable on TLMM 177, select
> > on TLMM 178, and L17B as its supply.
> > 
> > Wire the pmic_glink SBU port to the mux and mark it as both a mode and
> > orientation switch, so AUX follows the cable orientation.
> > 
> > Tested with a DP sink on the Type-C port in both cable orientations.
> > 
> > Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> > ---
> 
> DTS cannot be combined in this patchset and must be split. Don't mix
> patches from independent subsystems when you send something explicitly
> targeting only one subsystem.
> See also: Documentation/devicetree/bindings/submitting-patches.rst

Ok, I will submit the USB driver patch in respective tree,
I thought this is minor change in driver and could be picked from here,
Bjorn mentioned in abother series sometimes maintainers can pick individual
patches from series: https://lore.kernel.org/all/arsp-8KPqD_skD5D@zenbook/ 
> 
> Best regards,
> Krzysztof
