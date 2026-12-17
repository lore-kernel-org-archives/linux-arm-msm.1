Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504993;
	b=gxOuzF3V8agDfs1gL9BPVq8DDjYSOPGMIbhUkfgTVzzjU7YZ97Xq67eG8CnyP3yBhn60
	 esppqUf5I0iDbRkEU5Xo6aSQFf26pRLFpwsSt8V2b+zj4n8grtyezLifq56CRsfLWlAYs
	 cyscZ/Si99MSv3eEzlmMNnf8+NRbo+CuaFkJdCJSz70O3XFfD5ZX91jy1BCp4plTQ8gdS
	 SrQFt0EX80SlkpzEBJLkMk/oKHzip0MueQXYMjaOK1ECAx+j+AFrknkJ0INwZI0XnJ4s0
	 rQbO21VA01P6Nl01sxaglsV4FxD/QE9XT3Fc5mzbhiKwSKron1y3grohLHxSoTrf/GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504993;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KCTuZOoG7TLYwb/8I6xFAdmmWxBZHokx0Pv4/weTXCY=;
	b=N8VIwwk7m4Qd2oC9IVnPz19Z8mAqORPrSv6UWBljotNWyqAmovY4v57PBBNs91TwrphK
	 EQQjBJXFuxJLyYWwWLmgMvKnj4GG+qbmBidReZjzcv3mzA3DHNeEGVZ92cN3LUQ+GBDjc
	 9IfWzPs9Ajgr6sV+3gSKR0uGWB6BnwT7Hfxs7dNi3yOTXSLWrUDdr/+7+KKXnJJTZdhVZ
	 e2PeGf2zeIrRyeGEQuhmV8MMAa5L9PP7zAHyyWBKf7sEFa4TYhKuyQK/iX8ZH2vOUq3vp
	 h61VM7bPGY9Xf0xihMcjFy4FNOV23LzGQ7SeRGeXFE2d4tmG9VuGazGnEWQeqV6o5Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="A+/4PN+g";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kN7kNt5m;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3994B606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3994B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A+/4PN+g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kN7kNt5m
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoJHl1239486
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:56:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KCTuZOoG7TLYwb/8I6xFAdmmWxBZHokx0Pv4/weTXCY=; b=A+/4PN+gOwzyDJt8
	PnFGZ04zJsgGU1qqsY8b2CvrFNC2vAUqQS8kih0K1OSnzvxAbOvRCPjBsPzSenOb
	jes3QrPeUZBfVpylwVvo/TDLgx0iJwZXE9ywsz3hQU/QwRSMvsz0QXdLIJ0h1Eoa
	wpLkeTo6ZmP2mSG8A6A3yp3B4bmuV3knuj4KwIq4gXo68t7wvw+49E0i1Lq8TTTt
	d/IvO/Ib8iANRhGfTyNgerzIGJA9hdIlpDHMWAvfrWbxyTGnMmBPJyZ+GU85v6Hn
	UXRCrRKVsjvSZuaDzSyGOJXopJ1GEqd8A1lWO+ftOEMf7E1aAx0D4RpLQlzgzoKi
	H8VMtQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegcmu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:56:32 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-943fffbc5dbso15127285a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504992; x=1798109792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KCTuZOoG7TLYwb/8I6xFAdmmWxBZHokx0Pv4/weTXCY=;
        b=kN7kNt5m6oAOa3Puq7Nw0olISIC6tWTPjpKqVBTnfMWc3+4uGGxeA29atDiYZBNX89
         qYAOLE7OhKuRPrTZkIlhS1GIlRjnAN5qnjtSPiK8MulCSpT9R0PQnQUEJSVpA/Uq7ySd
         yqdt86kKoRPhMNAFVdKFNvTeT0tdtwa5234P7Gh6zZ22g3BMZlnb9OYCNI+UJ+jGzsaV
         eYOvvuKH9wsC/i1Xpx55ojxQAbzZuC0qcVrxN8PSYEFZk60fOgRiVPOGlGMqlixwM0mb
         JbiqIhZInIvznVfxcK1vWeBuEeoB/v6mU8tqSB9kWUTArqdFAsf+aAMD5eUtc+L3qatz
         euAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504992; x=1798109792;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KCTuZOoG7TLYwb/8I6xFAdmmWxBZHokx0Pv4/weTXCY=;
        b=iRYG6UhN3WtHVBhoZc5iN+QaEjVXOHVfYaacBlIYe9IRiQigpNqKBJUrW30eDLw9yT
         07ddFNoazvAIfaVfzUpflTOHcgE/fSXJjjROuv4RfxoFsfJFybITP6MvApL3BB4dgyRS
         qEhUg+JvcKrbBK1CzwQrBVWIuICGDPDWUG2JzOHWjuoiuoSYcvhiZpPMfRx6ATBowkx1
         2iV/C12zIbq+6ae/jUBe6Kio7y82eGQ+lEGtFlEJP/EgMTYpqUYCWTVBPaR1eymxvMoH
         E3PCove+NFPZK4+2uLzU+/f6BX2MyBGciQbMKvZ2BUlccv1dNywx1uB6tStcFkhXGm9U
         jEeQ==
X-Gm-Message-State: AB4q+uEC8uQATQ5oecm79tEDyoZN5OYC/PlsNaTJ4lX3nTfg3LamF/O2
	P+UyyVpTAUjRh+IbDggeCd4xS43SRukToM0xaZRBt67hX4eLMSA8ArC+iRZBNHGnUHbbHTlyGb7
	rhOrfMv8Yr1OyGz6YOEzr3VmNRJXAitlviAJO8A+CE3cnHnengWtViyaJwHR6rXXhdoqn
X-Gm-Gg: AZFdTZcOAzmTjcjRyY2hi51Zgh37nCj8H5Z8KK9RoUCSHzRAvuQ82Q5aKU2IDr6MZfc
	mWTNDWzHjprxK8PEq8swSdlMdgIgW+QS+u+r54IkuGVwNdfCgUqfpj58WjAo3RekKpGq9TEM/4e
	4se1kEKw5zLJyOZyGIrXIhYJI8fFVVrSTqYXKpOrYIGNJa3jiz0GmX2R/tmwMOsq+up8LKSWDcL
	fHJGLV6GLoZRl77yd7qkRQDzIAhmrWPB2iEZ8+emO/912ivknHRz/5EjajHBCYYu9WJMMuIxqKI
	oROh68gzd1I7wPqj1f1vyI0XvQBvVLPSe2f948j4WyE5SZkpYs6blv2qkLi0bhdsDpem8mp1o+S
	c2MR12yMb8qRPkoOGdjqIMCUh+/4aNb6KfqrBHW9Ougu5+memQNj7w0e4T/LH/e9I9GQ3p6ebVd
	Jovr7LYw==
X-Received: by 2002:a05:620a:a202:b0:94f:5f96:ee98 with SMTP id af79cd13be357-94f5f96f1afmr133554285a.2.1797504991589;
        Thu, 17 Dec 2026 02:56:31 -0800 (PST)
X-Received: by 2002:a05:620a:a202:b0:94f:5f96:ee98 with SMTP id af79cd13be357-94f5f96f1afmr133550185a.2.1797504991080;
        Thu, 17 Dec 2026 02:56:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0a00sm169059366b.62.2026.12.17.02.56.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:56:30 -0800 (PST)
Message-ID: <99659d07-447a-4856-8301-fc6db6a1033f@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:56:27 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8750: Add UFS MCQ and MSI support
To: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Nitin Rawat <nitin.rawat@oss.qualcomm.com>
References: <20261217-ufs-mcq-msi-sm8750-kaanapali-v1-1-70f0c49f65c9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-ufs-mcq-msi-sm8750-kaanapali-v1-1-70f0c49f65c9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX19WCXScqUZi9
 iztJ3/j3bvXcfxOVsjmpb95RnT4BPneFS1h1XeX+VIlyIf8LA8FkA64FZmPwRcJ40t4qm9Mk95d
 /JsJhYilsn6FMWURlVfWz+k/br8u6mk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX4+DUhvPJ0omv
 eDYgjEw+x9J/uih6pCdbWdPdkKWh5LVE2yRiHus3C0w+AolD1XfgbL8F1EVkyz5gKlLXm91V3I2
 JZ5erWUJeDzUhGGn6jy/TIsJbVr4oJnmGq+EKUh0qgR1IPLjT8mwAl2dtvfyXb8OLLO3p4TYTXn
 Tjb/5EG0qDX3f6vZpG2oBF8WGmPjBQ+PdC0t/5kDShdQFQUypCvR2NfShe9fAZrDv940dh08Bcj
 Nwp1DSIdnOk0BizwQHMWMchMVYjb0Odul6oP81MpW0exDoJaK+Phaqp664F26C8h24U+DFGxTDO
 Bw4SHVXkgOqAE79V+nqxkRR1wPXwg8+1afSvZAz5XvGu29+n6/LB7BlRXcAZxgEVx6yvBy5LAuo
 a/r5CZCGZzhxnwPdWz1dZXX2nhsFkSishDDV3C99A6oKx+xOTx/4yA+0ICx/y7s/gNxekOwPFGp
 3eG44efwXcYx/XbrnAg==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23bfe0 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=82lumVrxdTwnq790t_kA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: yNeZqwpZjDeZ-BZvzWugjc9VVaTFQ3sv
X-Proofpoint-ORIG-GUID: yNeZqwpZjDeZ-BZvzWugjc9VVaTFQ3sv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 12/17/26 8:35 AM, Giri Prasad Goriparthi wrote:
> Add the Multi-Circular Queue (MCQ) register region and MSI parent
> configuration to the UFS host controller node on the SM8750 platform.
> 
> The UFS controller on SM8750 supports MCQ mode which requires a second
> register region in addition to the standard UFSHC registers.
> 
> Additionally, wire up the GIC ITS as the MSI parent for the UFS
> controller, enabling MSI-based interrupt delivery for improved performance
> over legacy level-triggered interrupts.
> 
> Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

> Enable Multi Circular Queue (MCQ) mode and MSI based interrupt handling for
> the UFS host controller on the SM8750 SoC.

Don't include "cover letters" for single-patch series. Just remove
the EDITME line in b4 and leave it blank
