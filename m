Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305174;
	b=ggVFthR8fGdrFUPLOGdOEhT54JpKbwHudy4W5+0xIZSzDGalPDSJ+YCdE7uYlIdTgxRK
	 6i/Tra43An7TDyn0i9Uk+nZI9rVWtfTEfcIw2mOtIENSRtI32Q2hyQ+9bDmLzNTN0xOdi
	 hytFgsrl/Vou3aox3KLRTLG6yx6NjzCKo+dK0o+dkY+PLP/jPFmDvzQjdLhkff/HWE6ml
	 p04NarOTAbH+o05Jm14yH1cUKjQi7FaJjZAkEYNYq62WoXr1mbHYIjsmFywXLDa7ZzBMh
	 W0VO8Lk6ROc8mtm/ISW65VXH9wz94CeboQEuVCGL9r1FFpNTu0OVHFS88WJWyKnLYIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305174;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4WvkPYSKzG8UxYyXJ2Z+ezHu3RF9f2Uj1pQmhLVGMSc=;
	b=jNjY6QjKxjh8AmeXZ+AFwfw5mWuuJcm6g2jr4M0eag6eFCgoNcLMrxkpbTntDHPq1/XX
	 DOTt+v4pwDJP+htoBc0Xdt1CtxiMxVJDuXoh/Vhkjt6Rggyn+48moyUQHBrzgaEJbVRgR
	 UrhbRkV1mA6S0fg/UyVtIKD4/2f6sLS9zDtIagXM8wUr1DZyDpU7nekR2qA465tBJU+Xf
	 0Id7UzvQSjgbSonRFQi5bv4XrvZi2IJD6+LsVH9fzvgM5IkMBb7FfnWblDkfAkYfHm1wE
	 PHzNOPGtKvyZzv5WQeiLtm7i/m3apOUZWWLBj7+B7w24/r+Ln1Fcc8/EufahRLzTRwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HxbcmId7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HWRs8AoV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA9F606A339
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DA9F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HxbcmId7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HWRs8AoV
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGB0g2089722
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 13:39:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4WvkPYSKzG8UxYyXJ2Z+ezHu3RF9f2Uj1pQmhLVGMSc=; b=HxbcmId7q46ViPyi
	clCy+Hd7Ducwlc+sHKg17RZbyxBYksw9VH+mPiWjOE8aAIXuRJgFudMzWLVmx9Mx
	zU3gxY3wttrQbGSM6ZJxWnTq+3lfMrTghN8a8+DVyqAZegHrCIWdNcBaJVSP3QT5
	N7khV8lKBdm5SYI+jS9OHvpkiaOWi4Km1S7zxTV3qWt+AJ9wcLhsuXKQnNlWSHpS
	dEzpfxs+aOW82asrGUYJ6iJupZFwuDAH8jp3yXGbnhUiiU6E7Krq/XBMvorkh3Fg
	Iq0gtlPcjE8SG5SzPRaRbZUGe+ori1RyJyQ31lEFPTscmlhPaXE1b4QtIyjVG5sd
	D8MlcQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6durtat-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 13:39:32 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55cbd8c22b1so23752501cf.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:39:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305172; x=1796909972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4WvkPYSKzG8UxYyXJ2Z+ezHu3RF9f2Uj1pQmhLVGMSc=;
        b=HWRs8AoVH8MimCQwD5xTX/jGRUuH37ZYjdUdPpxXHZYOvgIEcvEBd3U53Dl5yEBxYc
         UeKR/lk9oWTiXOJMB3yfWJN4zLSX3xHMjQSbFbz/MtERy+81lxOnTPkDR5KwpW96XBA7
         b5O/AF/UPgIoA+zCCUHnVvh4aB5wEQhHkBdtWRRt7mcLrtvPxTIzUDmqNuS3QYYDCC8c
         bzeuAr5rMQqksrdY9hbgsnaIvciEDohfd2qfaQbBCHxeoblBpLh015wlbmrqkgXXldT0
         A916sAYFh7lqHYSn2vCkg62R4CwbloxGQOK+r+BVsYxZU3aTTdiPhJwGEmwTV05/1s20
         4eag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305172; x=1796909972;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4WvkPYSKzG8UxYyXJ2Z+ezHu3RF9f2Uj1pQmhLVGMSc=;
        b=037QkkFsrIDn0T4Iay9AHMCirnd4jfECQ5fqUP/FMZwVI7u6CAbNFMIrO0b4nU8dE6
         PP5Z8O7E9L7Pi0O0ANra8/TXawvD8J42zj+gCmG6DthPyFq4KVQJ3N3REb5PDPiyW28a
         1B4igZO95xcAHwVOaOSy4OI7y4Z4zODvyPgbSg1Y2v9PJyoFmQUT1mSFH4biy7KxjjrT
         IC89LTLwCoCGL5joSI7KPxPQeWateID30+OMjhmG4xLTKDsbhNO+ZbqLto9gWjPMzZMW
         NHuowGtxNqpcGv7dy5JoftsxyXbWdCYEtlw3PAAXZMxGgTbMLzwd6XozIOCE04D9Lcum
         xRhg==
X-Forwarded-Encrypted: i=1; AL+hErF4QF9uKyLQTk5gg5vxqNCYcN5V25psbZt1gtZhoVUA8J197U8Gr8JzlByBhiOlo2fWL/eR/VgpnLAGAGAn@vger.kernel.org
X-Gm-Message-State: APuU4Z+iEey7CI/Kmz4LeoC4jxv/+jpIAmU1uV52SHVXy2l4xfzgR35s
	Iliq4YSyXqCzSfaAHYtKjO8RPWSJTbLkQpKWXBL1A6JwPX9j/Hp5vyBh+8qP6yq6ELTWWQB7YK/
	sTVW+QZjT0qCddfCSU+pSoLQWpkHxC39bQKWBdDprL9Pipe+sQfEMoRtutXFalgOtFUPI
X-Gm-Gg: AZFdTZdp9xp5oy08g/kVq5HXnn7g9fnh10vN2JsBVN9b6gvzW/L55gbAXaL65865KOM
	tfpP/Gp+WE/FDSC0NsUOnUrkmge6+/WO1XmmOqBDv0n3h1H8/22x3bfNV8PMmAi236LhgfPyZOm
	C0nOqA0y0F1uPFAv9esIs932MKLmEzRFsCmYzmU0RduhR+b72K+IfFTuEtogMpUo4My4dMYu1dB
	KO97WX4xad43Z5fHHJloMdJ/pUwtoiFL/gCqu9Q7gGb8OGnyOgrJD7FAdkCqnGC1RBndVNPr0iM
	hyECKPXAGLVyK6ZRH0Ejg+/YPt2w7abw7R9tAZtvipY6APeynIZwf95uC9c0TrYWyQqBZmehvRW
	M+IPFRqYcIvEavggE+qz8JIrbOtsMin9wZeGTlOTAEGSrOmUe181wXjWL7Kk4+NmJ9C7Tpw==
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr25472361cf.3.1796305171591;
        Thu, 03 Dec 2026 05:39:31 -0800 (PST)
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr25471821cf.3.1796305171001;
        Thu, 03 Dec 2026 05:39:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc5396sm1446122666b.58.2026.12.03.05.39.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:39:30 -0800 (PST)
Message-ID: <b0d40ce2-bf56-4c4a-8880-77371054bbdd@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:39:27 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: nord: Add EL2 overlay for remoteproc
 SMMU mappings
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
References: <20261113-nord_soccp_el2_dt_change-v1-1-2a7aa55d97dd@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261113-nord_soccp_el2_dt_change-v1-1-2a7aa55d97dd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: BSYscKzf05DAbQ91Nq3nO87l-kgU6AU9
X-Proofpoint-ORIG-GUID: BSYscKzf05DAbQ91Nq3nO87l-kgU6AU9
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b117114 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=7Noqv42ESsYJqCCnGdYA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX7Pmcy4lG5/An
 yk4KBr0s8Unu0k1UndkU0UovgovdbbJnjNePWD8DqrPYoJLYiBRSoS45WamR7hpLLl342LCx6Y2
 9WvbSYeecj/9x6SJ5UnrEyxmKG0s6BHAJWdyVqOnjby18NFSlVf++OTSuWF3BiqvkOMG/i1fBCC
 5ItgzHSHaa92koRciu+kdJC8NxQaSYZhRZI5LJQT5+45nAiJrgtOBdaVAg+Pc9lVBWMlqcV0f2Y
 Xe2F7kQSQoo1LvVlu3fVkTAR8uWdWBT6rgAhNKZYgSIGrmytEC24AUFuth5l03WNrdcLZM1cuFO
 /9fYdARxH1spBosY5YE67fPUNRqRGA7Urah1LN18U+TNZXxSiqU69j3PGpdTUBYcEwM3Aa+YK6Y
 TaHRFQOzgU1xPs90IE9PlXuZXxekkuNl8H5IGfVGuSn6qTYFr8POWVmgOsrHkdXXR7UfuPW1V7E
 /1MKEIuqmwGhwtg5uGA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfXzN0WC6RmgFdo
 513uMXpVp/U9irDhZuXKpa4APlZRn/2LDJDsI4nG+a6xUFCBWiH+cxXBeVwuVwuSOcXbpmWE6jw
 j7BCiTqFjBpBBtF+xoWVyhq4L3SAYK0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/13/26 1:54 PM, Anurag Pateriya wrote:
> Nord boards currently boot Linux under a hypervisor that manages the
> IOMMU streams of the remote processor firmware. When Linux boots
> directly at EL2 without the hypervisor, it owns the SMMU and must
> describe the remoteproc firmware streams itself.
> 
> This path adds nord-embedded-el2.dtso overlay carrying the iommus
> of the ADSP, CDSPs and SoCCP, and apply it to nord-ride-embedded
> and nord-rrd to build the -el2.dtb variants.
> 
> The base DTBs are unchanged, so the existing hypervisor boot flow
> is unaffected.
> 
> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
