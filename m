Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727867;
	b=FuWlRBrgDmyRtTfdlCNW5QODGIzqTF7Isthxiqqx2oDhLb08Ab+jiX1Hrg5ppkTxvrmF
	 lVaWlOPBiBX8qGrsirxhspf/ovleDjwEIPz38wEpCzgvjKinfmBMxu2Gaa2/LCISDyEkX
	 PUZ/ZmOxgRjpbgfzlRNeBAfhkGP0awF54MhyuFvax0P7szp7j99etgeSKNThFtLRHrqzM
	 Rumw4rHf8DCOxg5MbOcFERasMZOAQaVQwgxEktBFKwAWGcgHzeCvjxdJPSNm0lCXzimY2
	 CT3it6ZamuGrhoEJMDHRjS7F9+Cds/CN46VE6vmey/94qyett+faKukkDo/pNE4ybgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727867;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ij2Un8zbar2eCykPXjaqm3ueUOLbGZ1AdSGZbWW6awE=;
	b=a5BpJu2Nx4dgyO5AragmL+9B0ZeNa70/AysBQA/Wc5fhpi1ijTGCtPIgWl9JRdNNDN1T
	 3pjO4HbmYtP2iHCBDD4NVhQrxUDUJYgkuTKi7gRB7y70m3KlaGFWHf41+drmAWCW21MJa
	 r1dR7bbQquXt4GGPhxrJwMyTQAM7sNQyEVzz+s3//Iro2GZZtk0bRDPvWxDb3GVLmfQ0c
	 XcIwzUJdNBAzaU+Mbpvrq52zd98BxMPIUZJL9ocPaNS1WnYqfmWNkCVMNMIy7r2RQYzYa
	 SPD3nAcbOBzSoeOjK7f8giZ8m412Jwre6Op47jbyYx0eU2pir+JlW2B/uzH/jxhECeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Xm3/TwHV";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iqrPtHKT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD3E606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD3E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xm3/TwHV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iqrPtHKT
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886uJQ2871964
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:04:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Ij2Un8zbar2eCykPXjaqm3ue
	UOLbGZ1AdSGZbWW6awE=; b=Xm3/TwHVtYdDER99Ge6X6Y51WwVmCanY3T+6UMdY
	I9UWJy44HKMKbkN0LyEMMzndM2mvLbEKKvI67CL46PIMlR9E0z0gw3Qm3zuUr+QX
	Eggo5B0BKvzYy3Z0s7C2/a4jZkA8DJvB4xArqxYmxDpmaUi3Zxuj8jpZ5cKKguOr
	BYBaGvhW/5BQI4JyLCJ51qZkawsukKXONVOZsXUCcfjYmmB7J9Cy3/IJ5YBbAw0W
	5kVS/6Dy4gzPZG2ZCrgX5tLO39bmzSTZ9oAXVQ/HO0ciRJ8pUGeo5eDFItJT2/aF
	C3aAch2ZRScpKKnlVb0N4Ld1Xr9waUVx2Z4TYfJEqsa7OQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n8m3a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:04:25 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94975041698so188725685a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727865; x=1797332665; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ij2Un8zbar2eCykPXjaqm3ueUOLbGZ1AdSGZbWW6awE=;
        b=iqrPtHKTjt6URlmMg7nU+DSUWjCwE0VGSQg2N9ecuMCf5TPEj+sEqkwZ++Ags3qb/Q
         l8n7nA3D0jWjFtpIPazumqsqP7GgsRdUakDQg8BvZtOOcd8w5DHba8NO6b34Dr0pKBOx
         YNIorPU0DgGp1bOidyXdZ6jSerXpGby/5SpVVamlLqghg4lpYxGP8QxHs3OfBFUqKaot
         mIprKVd8KMiNPT7hdk+I4oWlpQT1ARzACTEewHGwZ2AQ0UFE8RnHpUyyzNh2fQ4IezhB
         UglT8i+VEWp4vstLPwsw1yEC3/gDteexB4YOokJCPhXbiZiuHj5Hl1f5NIq/nFU37yRm
         L9RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727865; x=1797332665;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ij2Un8zbar2eCykPXjaqm3ueUOLbGZ1AdSGZbWW6awE=;
        b=RFco/0LvHhSPWJ+NhqIpBaUoPn2GRbWVk3EeuUlNYUbAPwrLZ4xZnHO+TI5txJhoD/
         p4BHZ9ovSv20T56Q07x3clGkJ7jY+ezBJRHWOrDA35CUnvHiSwSSYLWPYBFoL9X2u/7X
         JW/JMwOSPgftuKYxkiCatiJUolzGMZpe4CEpmj58ZNgz/QzYE+2BMFbGeqdaZhEiomPO
         2hYsA8bW7nMj9A+foaLryh284zdbZVua2n1z45tbr0Z7EM2zbLhsH31u7o6tMtGzXNxM
         SllPkyfkSnalDEM4stz/mH6glX6sYw5OwAkC/EBzVODqxrpqhy39s+nbila0FJ3qOn1G
         YVvA==
X-Forwarded-Encrypted: i=1; AL+hErE4NOvenIyeOq3vf8zcoehepHCfTmIXhzCLb64DbqNC0s7bHO8jhzOx8u7cMcCHc0FMoAdaK6C33GMxdEjP@vger.kernel.org
X-Gm-Message-State: APuU4Z+P3GXXWZY0Tts9vH1TjJk9on9JnfNsZ6/ha59g/QFy7YQoVT2E
	D06zPeqro9IO3AVJQhfMp+vBVrPrkmJ3Zo6naTW/AL+hcHPXnr2QZwbd5nSL1YCBHg8GtHijOrD
	Zz35G9clebV7aAzQ74MhKDDo4K9indKrDy/tlQUB7nxYxTkmEDtfNYLSzmGlrifE1Q83x
X-Gm-Gg: AZFdTZeH1PsNMIixHaZ/BB0lyeMmMte5Kz+wT8fCtczytwM6CnPabS7PLxD8L7Zc/sV
	QUM9XdqdTGGFX+knCew8XCVJ0jVLQaBAkrbUG3lpoaAlydBwTQ+n9luW45YvrxxMys1l9UVrDF+
	t+AefAWfSl08chdtsji2iaap6Ya0UGzXkwBha9xUZ98JnaSlPGq8UImiXFfLZyXSF6o+L/11UoM
	sObRLc4SlCBebAFHVzFQJJIM1L2DETHxeFUwdTmRblthxmOcYdag2KWPY/vefDTQqbmC0MdwS0A
	ATXeW0xZOT5Kheyz35oWTaiGdBjDtDrI33Y+eJqd4gyMdWKcqHYUxkoCskwpwFSNaY5IdGlb+4F
	Qu1HXulsMkyzFcn1s3wv2nqv6mRvIeaTuUa8HG1B0+MgcI/4tbSKZ0JGqp8LhMA==
X-Received: by 2002:a05:620a:448c:b0:93f:4a02:ed99 with SMTP id af79cd13be357-94ab45d88a8mr356220385a.20.1796727864762;
        Tue, 08 Dec 2026 03:04:24 -0800 (PST)
X-Received: by 2002:a05:620a:448c:b0:93f:4a02:ed99 with SMTP id af79cd13be357-94ab45d88a8mr356216285a.20.1796727864095;
        Tue, 08 Dec 2026 03:04:24 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bc9b05sm71764995e9.7.2026.12.08.03.04.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:04:23 -0800 (PST)
Date: Tue, 8 Dec 2026 13:04:22 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/4] arm64: dts: qcom: sm8750: Add CoreSight nodes for
 APSS debug block
Message-ID: <sznxqzsnugeqmj4u677mwg7lh7qbl6uxqaijwuihcmu6eaoixe@z7kkhmomayjb>
References: <20261127-add-etm-devices-for-multiple-qcom-platforms-v3-0-0037736dfbc1@qti.qualcomm.com>
 <20261127-add-etm-devices-for-multiple-qcom-platforms-v3-2-0037736dfbc1@qti.qualcomm.com>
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
In-Reply-To: <20261127-add-etm-devices-for-multiple-qcom-platforms-v3-2-0037736dfbc1@qti.qualcomm.com>
X-Proofpoint-ORIG-GUID: xBfN9DxtKUGK9JYQfFsmjpBXZyx5b5ru
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17e439 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=gMjD2BWY9IqokjSQDS8A:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX0pt9QwVyMOkl
 Zezxjkp7WnSRi9lGFkM6fPszXEWpX33TVFQjB9PsJYt4Ei8jLqq8fY4Umovbx2rbYUF9xltds++
 uZYrc9T6jCJBarMml8Ajza2G/FvO9b4=
X-Proofpoint-GUID: xBfN9DxtKUGK9JYQfFsmjpBXZyx5b5ru
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfXwgTplsOJyg+a
 kEYQ3lcUJS0l3ZETBoFaMDDgTBXC0V/Z5dol8SORjKdkkeehzbMsXtdk471g6LhQznS0nO0cxVw
 2jcPcRwoxjLyGHY4RvW75VMYzKIOLA1VKq953E4/9Gi4rmPjQ+k8pqssD1oYHFInRvJT/rSywE1
 bX5dhqMFCwMC6M4gP7iSKCWGLDl9eg8QD5JV+Nt55Cn0rHh6nTBI9b5757FaCoNgQ5pLEdkM4h2
 kx7lGJ6tNEXi2GmAboAMTcD3TKUrCgSTOVxbDIC6ZRo2IpdqZ1ghFgELT1DtWUSQyX5W4CxpVhY
 igv5IPCBVb6i7fFJ9GzTn8S4q7p30wOxWevno+rswj8UzF0sSuUzsbiJY/f9DHTlQjRu+AOXlGl
 WQ/mlmntFvCSdATDocPo29KxJ98SyM2GMGeI1o265jEc+wN/2tfBNQvp6WYY5/OYvlL1MZxGpnR
 Ld+RnA2lTqRdWlUnBMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080036

On 26-11-27 12:37:35, Jie Gan wrote:
> The APSS debug block is built with CoreSight devices like ETM,
> replicator, funnel and TMC ETF. Add dt nodes for these devices to enable
> ETM trace.
> 
> The replicator, funnel and TMC ETF nodes in this block are physically
> powered by the CPU cluster power rail rather than by a dedicated always-on
> rail. Add a power-domains property referencing the corresponding
> cluster0_pd/cluster1_pd domain to each of these nodes, so their power
> state is tied to the CPU cluster domain and the runtime PM core can
> power the domain on before the devices are accessed and let it be
> powered off otherwise.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
