Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251880;
	b=GsJacjC4pnFJ9Eq/E8Sw9b10OTBM4NJctkdVbhsahVUVFZYfsKnIQ0lC+M3BR5/MMrv7
	 8eNDWQMDx2yLGDw1HCXjBFYCzEfif1UA4xgRvHpDcoXw1MgGZg+883NofAOSCAjkoTEeA
	 M4r4oaSdnfkhWAREiDCZsfp+FYLUR8FWrz4G07HblDClpT2MECbCO/9LY8lXuQvMJIQuJ
	 O8edjOQPbYietQvKcqZbkzcopin96WuxSHkaXU9d5WyLWAEZcK/RZN8s/SmONdHvwizws
	 GD7nHX7HsqEI238yhCyavqkW7iT7jqPbq49RFkh8pzWcbe+VhFJ/HEWwjr1q5z4NIRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251880;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l2/MMA0jX3pNl4IV7fYIAT/aLNrwQUzFqFCxRjEvSbg=;
	b=eRGD2JT9WNNRLjG9ZJpJZrW9+WiiTflFIMDzGbIJzmG+OqWf6FbJf9g0JLZn1RHIBJHx
	 BjamvdqQuPjoH0WUcS6svttPnYIM7WjwS7F399TKg9ubWQpIzkPo39ZF19jfPSYmCciJc
	 7fq8t+lmIFZlub5Gi8Lipy0B9ZKpSezWbwCVxjWbPtd3HkN+hj7bHRo2Es+WmeQRYJFt+
	 Zd9SVFR6DprswpKyROJcgNlxZlHk6hr30eFuCIEPpw1OtvGONasOh5Zf9wWPWvgzO8Ylh
	 Wf2Sc/fCf/DOpu4xTAkNroKicPjbqynhbpAAPAVCHvd7dqg70V9eV1sDbDaV7XWqtwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oAfGDSeH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jQqbh33B;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C97A606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C97A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oAfGDSeH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jQqbh33B
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHZlM1966775
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:37:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=l2/MMA0jX3pNl4IV7fYIAT/a
	LNrwQUzFqFCxRjEvSbg=; b=oAfGDSeHKBcMJBtTQWYSPXkd/ozMj0hektwR6+hW
	B1HNqUM3dL7n50ZTrw1pwAnCHBt8aqLHpo+DUzkFRLPArvUl5CD/j4vbXACAIqHy
	3kCGuEofFLFxB7e7Bn+3vQAOCQYZWk8RSLHC8XxledVCsRBsf5VpuFxVwfGuC+bZ
	AnzzfV3vbnDeLKoCjAu6v1pSooRZ8OGtFvGvg43mLPZXGjIp0Yft+lgw7rXLmpP5
	1MNyK63YfuLCnmZVgf62CgzRdCGbGy/Uywi5bmjLW71aPeL/zfyQuNPc4KXpnR7H
	sjk6TmT4BwNHftjZwiJjlcN1eiFlJG4jTvOhI4so01WN3w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu8qqs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:37:58 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5602505b32aso6543861cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:37:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251877; x=1797856677; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l2/MMA0jX3pNl4IV7fYIAT/aLNrwQUzFqFCxRjEvSbg=;
        b=jQqbh33B84VD7dkP1BOFcCke8w5+jyqbolws3Sxgbe0DLxXynGGBnEqzEHrNIo66DY
         rgtvrCi9UmOCJQiI645qqDxH0yYZQGXGSGc7jZsN7T3Q5/be0ncp2YTtQnOR9TnB5hKi
         +TZnPy+ivdoyEieYBMKc6TLao7bXH+zNb8LqRU0Jale8xmTJvTr21h3BBVI3qWKX8Vu3
         eNHphiLYoOxB0Vs4XHlU0Isw059RRCbkm9LFS55lBEVe02FaGc4Zq3253TRGEZi+uybB
         XAEfqjiF6F4/MNiXpKGxVkqyjKG2z7UV0Tnmqu4genEjZczo3gArQR598rE4hrFPZYEh
         VorA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251877; x=1797856677;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l2/MMA0jX3pNl4IV7fYIAT/aLNrwQUzFqFCxRjEvSbg=;
        b=viE8Tz4Qmy5Rtf5eG7jGgHgO4YgbnETPZc8QlqHJGU9rdR3RrXfe6tnLUa9tPAt/wG
         QwjHjUo+I4YKAfmmuVunQ5vpiQfEkaGM33zMb18gptoBfc9ILNfSI4S2J4ijApABPvgm
         hzGdY24kZyvrIaWCyg1Z6NkgpAWNm6QF1Ybr6YGDsN77vg42mJWhsw4+t5i99UgfhB4B
         H26hn0/R0iJ8Nx94GYLyM/jPY6srkW/l3C11+fwK+Z+K/RZJssw4y7cZ+s8o/cqENPyB
         ZSMmJQZaAjwHnJ1v0GSsrSnE3S7z29z5h0Wix5pmlkupKqQsUQU0zhDdyTNiSmCQt183
         vRuA==
X-Forwarded-Encrypted: i=1; AL+hErGDf/X87sksJ19EZ7lzRQ1FY97bVJ7Tg4gNnKuelUS1n9GYDyH0NRtoaFe++ZdgkGUtJMHfjAWLkP49+egq@vger.kernel.org
X-Gm-Message-State: APuU4Z8oRkaFG8jRwkcTwbrd1nW+HsdVM9V+9yAX22xETxJ9fK6vZ/dv
	+nnNN3vAix/HfSOUEKcGRfK5bVufXv2rSQkqrxz9rDsECfxc1Oz+fEXHUPmkLEpyj/8F2K2U8Zn
	AXqUlW1bUDoMRQRFKQMAfjKLWUqagG+42Pt/4csQoSCrzAPlSuERNSJfJ+HJVPHtZF4aB
X-Gm-Gg: AZFdTZd+8bxxNn71uSvWj5aWW+kqs4249bQWpKTaRs/h1dwoTKl+ThJjXkRzqRd2OVv
	XXtF0ZG0evn/eMFrPpdyBP7bUCEQKVQX56xyCn2a/+I/hpY8gRqixrpKqztfF/ezGrVC5njvw0y
	U7izJlLbyOHfGKO40PQius7UfhuTUNYvehs9tmXcoIYLOmCd+oNN74JAwGUw2IdSy7hR7lrkZFu
	7uOxGZPvqeYTLpeVi9lld02dZmVRCUVp9d2TTFvMRwzuoatKsmLDuik3jNZthpk13e5wORmgSdc
	BoYeQ2ZfM8Gwq7jFXYoOl4nN0V0Gizvfnp3UO9F22ZY1cLjX/xP5wsLUbNcmNiCwIH5y/DQnUIz
	EuZYyRlwdJsOCFiWKc2h5FWi7ie6MckyecPRwlMx0GebvPW5QBXOXsZ+BhFuIiHa1DFsV/PuR
X-Received: by 2002:a05:622a:448:b0:55e:323d:7828 with SMTP id d75a77b69052e-55eab5dccddmr111907641cf.65.1797251877118;
        Mon, 14 Dec 2026 04:37:57 -0800 (PST)
X-Received: by 2002:a05:622a:448:b0:55e:323d:7828 with SMTP id d75a77b69052e-55eab5dccddmr111907151cf.65.1797251876477;
        Mon, 14 Dec 2026 04:37:56 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af8a097sm1298295e87.25.2026.12.14.04.37.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:37:55 -0800 (PST)
Date: Mon, 14 Dec 2026 14:37:53 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 10/14] arm64: dts: qcom: nord: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <4msvdyfa5te3zrbprqmtazzky33zlhbng7myqnirbboxje4akv@4vj6s4sw6znv>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-11-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-11-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXzVD2tARgMqx1
 Surq7Ck0mKvPf5QZoSYUx1fMDSC4dS1dCNrqV46U4vkbimGGyeh837ii7Ekr+F6ZRZBioN2Wb8+
 30dnvyRhE0J9o5JyjZjXMAx7AfDKVGNb8baNmBQVyYsmgq1lx0LAZM0q4QVwpG3dpLObZUdMOT+
 qCAWXlyDsCOF0r5PkpGTQVH0UP4od20srIjgDvlNM7inArG0TJv6QkKcshwI2E0r8EZNgO9Zc/1
 /tVJ010/53t9j0Iv1X7LSNeG/RFoPK6hYh0DcJjz8gzYvbYD8GIsz3pM1HsrKsBiMzMZ1wQ7SYs
 BXSR6B7l+ua1xGYXODiyk+3+L0qoTofOquVrORtXoWZsBQcdobXxPBuMW7Q+h/XaUKzg7fxagHm
 97eW5Q2OYiyNiNeGN1nTCTysMW9TKZJKDiBrKfTyz51tZZDigiXCNx2PBvdg8R5JpQqQfM+thpB
 ViI+4ewjML/zN5kqahQ==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fe326 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 6XFj_ukTqgb6GEPbHUMHc8BIKkYanC69
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX/+GwvExkf/Kt
 rF3JEscMuJpCffCT/GqK/ZVC6A6diKZ531PuMpECbk6E06biey0LsfI8/ewhDbyraLL6U8RAzbh
 lcpeZirZnM7iBWAy1EtoMPs/2RRhUJo=
X-Proofpoint-GUID: 6XFj_ukTqgb6GEPbHUMHc8BIKkYanC69
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-13 15:54:37, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: dca3e74978c4 ("arm64: dts: qcom: nord: Add support for ADSP and CDSPs")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
