Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809275;
	b=THTu3rO4zDpXafUKWvEjSR7gSH1sForKvmokYP5+Tc6D1m2kKSusHWoe/iRgUAIGuaHf
	 ytAr7G0dEREDcL9bf2F3sV5Udm3OTN/+K9s9Ow5v6Lk7B6QwYTBxpjrODb5WTPrSXRK2m
	 Z6caMpeIMgjqPQk7ZTnexQhZcshmg+shzvIial74misw1HEGF0HS/B5sBjN3shyvMb/gr
	 lFl4MHHVS4K+QrEu66B0uc9d0yTrYDv4BKJNbJq9sNcc6hr0SQPN4zFBWNpxxZ4m9egrV
	 pstNL0TuEn3M2nMWe8bUglCzFsfeKGm57p9RqbisRZCn8TMnT+DBxXxHpdyYZysBbrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XuRGrN6ur0BgqR513R01K7MgpHQmlCIlyWbWYIrzGR8=;
	b=LfV9SZ/A8nsmsFE3qOdUZvE4wSqOGDBFT+2qlptkMsHW/ub4LI53qgDklW3eXYf6S30Y
	 WuXVy87sp68N5sOxHnd92bVwnR5cX/IsY3E3i3LD3rDqScc7IJLpYTKtn/gWryOXDazsd
	 by+/obyjwOoivmWViI7VeCbA44Qy+c0/YnbqxZC/J6r9/79QGMAPnshNQow2hhjT6P3QC
	 sas55Yz12y2uxAfezg1E1hKlowwIHKYlQJGFdaB+c/Ybu/Asg/M3pmKmLDB6H4OHedcRX
	 rOHFo7JpWOnzNG95me6Gm39ocjhbEY7hwFBrBpYl60HRC32AghzXen00HyVakLJEj8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MYUn61z8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O5wwurtV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E55606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 09:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4E55606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MYUn61z8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O5wwurtV
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aRuq1111139
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 09:41:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XuRGrN6ur0BgqR513R01K7MgpHQmlCIlyWbWYIrzGR8=; b=MYUn61z8L/7N70BG
	1HiucmdAqL4xQ6u4Q059y2M1yDx60sRtARhCd7ZcMDcoJPthqVjmoXyFvA9LH5Az
	vqlwjJwZyTMM7Cka9R7F+m6eW7X9YcG8s/P2HTRUAP7bLCalyq89nwyEN2szwmo/
	8K8FXYBV3wL92txQUGlvT336Uvb3YjhnGpn8AmemY5wCn4e3SdxoG3eRZuAGKtqG
	K0Kdvoh40n/3DPfVpZeFeQDBh7cDBaW5Fp04eAtMi4psFxoZaVhmMDCELSokmtRL
	R2IRf3CFJqBI6HYZR2mkSGD7QkMSMrq8DxI1MXLAb8J+wToxeGI0tOdw9RefnHr1
	WjuaoA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1awvt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 09:41:13 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55cbd8c22b1so1250921cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 01:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796809273; x=1797414073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XuRGrN6ur0BgqR513R01K7MgpHQmlCIlyWbWYIrzGR8=;
        b=O5wwurtV4yKXBX2a1P2Y3NGOpSHDa3XES03tuJB9EFg+9UJr1eR7afOl2BxOs20GOW
         qi4HMJb95sG7f1GrK2Wmtewhnm6ByvJ0BPVbNFQc55ErlFjTGDCewzEgnTt+1N8UmYJ5
         +TqA4r1HuOBVdW2sEbFwKysGFsV+8lVfcCLDtCD5SpFTEZmAmQJj5GbjLaseln84qH9v
         RvNEY/4anfRrTrD94S2xb4ixeyRvaXUBLMrSo+5/74i1vt7errJi7udgqXjoAwDOgaij
         TbkDn8qC0jT9S9OUWxduCFFTMocRtv0swLw3FJlEKpvUxU4Xfnh/8L8jYZ0vBloFe1Bc
         ohqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809273; x=1797414073;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XuRGrN6ur0BgqR513R01K7MgpHQmlCIlyWbWYIrzGR8=;
        b=GYqW7vRWDXDOHMAsobwt+4V64mIyAG5o2xvMDUqsCY0owmI2L4cXqsryfMR92UFwUD
         uDNott+sf/8nV2CzF2zHb964Ks1BsWQ90A4x/PsalObxJSFoypGQX7aGyrO1KambwnvD
         O97+Hjlrtkzf5m1ZMnDuChR1V1RJ8B3JDc11OaZxF6Da3oO9ShddfYijGUp9TMWhsZbK
         cqNudjAPdgc4mhx3XTIsa8HNDTGbZIuTXZOLKMHBER8Ct0mHUJefXELGjud6ja27sq7I
         kD6id8rJva+P0j2pMFVoId72y/HuHx3n9RlY0nRFKqSfz4SL4AkAtRYLjJgpRNyaTAbQ
         tztw==
X-Gm-Message-State: APuU4Z/xuE7VxVrJhNHJvFqCMaex0mTAp3mSlG/JxaNr5Ca63s7SGWqT
	vltdexCE7XmwyRAv7ClKQRHIyG4BcMC/WpVnxO5dT3RpW0FH5B9FCTXnyayyBhSAyCxGilCaQt4
	qyIX59Mrdtq1QYbiDzl3vgbHn1vjSwn/xM9yXtEiXIMSzHFhR/W9QD4DWyAShcuDRD/9S
X-Gm-Gg: AZFdTZcVVyEImqFOILAAYupBAAV1dclUhFvSZoNplxFApLxe1AZh9oio0uqkM5/4p7S
	/Jn1jNGE/E/1FKtfnD0dggAFbdwT/+p5WOjMpU5vM/1ZWCxfYlaz52JA3pHdVw0jA10+r5qTlJr
	B+Ml6bjV82rNFr105tFNjZQIqvOzqi98UlnVdRF4quC1EwlHILHhtzpYK8Ta7/8COZSFO8pq//A
	TNlMX6HTiTLqasiw4QdHMqi9H+sb4yD+bdGh/heIG7yL5+QIXDqobCHzHzV7cbi025ZOXRllccV
	wSZHKz1XQDzi1AgO/3yQqXpPxc/4EQtSTtLv16bKDJOlYCHqfu3yJFw+jhpGDAbIRvRE6Wl9Yhp
	dAz/5jJbGWZfSgkM9LB3FK9EHkgv69Ksm5VbBtPhbtSyleu3v8LMsg/af2rfgiqz/upxXuw==
X-Received: by 2002:a05:622a:e4dc:20b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e850776c3mr7614651cf.4.1796809273131;
        Wed, 09 Dec 2026 01:41:13 -0800 (PST)
X-Received: by 2002:a05:622a:e4dc:20b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e850776c3mr7614221cf.4.1796809272543;
        Wed, 09 Dec 2026 01:41:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9995csm63549666b.84.2026.12.09.01.41.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:41:11 -0800 (PST)
Message-ID: <f38baf8e-60ba-4e95-980c-7b2c9d199205@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:41:08 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] clk: qcom: gcc-sm8550: Do not turn off USB GDSCs during
 gdsc_disable()
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
References: <20261208-upstream-sm8550-usb-gdsc-v1-1-2c458c26e366@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-upstream-sm8550-usb-gdsc-v1-1-2c458c26e366@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: EhONda66L-e75VsrCWWQsU30JjXWZrbI
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b192239 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=gRXxPLpjTuWgyAaeHogA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX6Z3RT2JSOttW
 R47eD3RON0HTwcudhEJ0YkAG2hx7vnD0g2eVuuuizhWxi5l4vHH98e6LqsBSLScRDD2k72XpaTK
 Hwe5yTJv97cwnGt8Sfvjg1jQooO6puan4ARczDcAkcLBtqMPd/gX6O3Ue34sdKps2qOfOpf4GpE
 WJYqzAGEnJQB6/3COlPdCrT4UrjSAIenyvyUd82TJYLB1BKjXLw5Hx3No6xOsr5gNMsm7Bvk3AC
 8PI5qp58bZy60p0qaxB6NTbbQIt7kiBcIu2srTRvaleL7hGuPooyvANwHQcgAxUAPOanXamyKkP
 EpUeNaUQ3ueqLcH4/LhyxeIb26fqwUEog638AjHzrLKOJZYdIzyuib/hDx9f+/sc891L0vKDdGj
 eh1DjeEV6aOD1MjqldoNKs7eWIe6DnANb5pKW6sfAIlDHxBhwOOcYlUsInl+oZzztOLJSg8vVFd
 y51ldXB0ROqamuyt/bg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfXxEqkMyWLVfQK
 xiic3ZmbuafTLBalQ/BtzkjAc8N4xQhkbWquHyMT4opn5s11GhlwHsBfrfpG70vooqs8I2DIiy9
 VNNGjEiPiFkigMKjOoHBbwo5ddLkmf4=
X-Proofpoint-GUID: EhONda66L-e75VsrCWWQsU30JjXWZrbI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090035

On 12/8/26 6:41 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> With PWRSTS_OFF_ON, the USB controller and USB3 PHY power domains are
> switched off during system suspend when USB wakeup is not enabled. The
> controller comes back with its flops retained (RETAIN_FF_ENABLE) but its
> memories cleared: on resume in host mode it issues a DMA write to an
> unmapped address (arm-smmu context fault on the USB controller's stream
> ID), xHCI reports a Host System Error, and every device behind the root
> port is lost until the cable is plugged in again.
> 
> Keep both domains in retention, as commit 8b75c2973997 ("clk: qcom:
> gcc-sm8650: Do not turn off USB GDSCs during gdsc_disable()") did for
> SM8650 and as SC8280XP and X1E80100 already do.
> 
> Tested on the Xiaomi 13 Ultra (SM8550; v7.4-rc5 with out-of-tree board
> support, gcc-sm8550.c is unchanged in linux-next) with a USB hub behind
> a USB-C DisplayPort monitor: without this change the hub and its devices
> are gone after a 15 s s2idle suspend; with it they stay enumerated.
> 
> Fixes: 955f2ea3b9e9 ("clk: qcom: Add GCC driver for SM8550")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
