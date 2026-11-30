Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026699;
	b=IzbRBJneFvymYEuUgsTLjr1r0y2bR0Pb92vCXFO0tunHf0QhZ51sUvymZIthSP3Cn2By
	 5EWkcqSFCMFhuKw4b+86L08m4c6RVyIeAdIYE3KsdiqiYOxC8CLEdrJ+9ej7GAKpqW40c
	 iEAdlSMgDGwcok1jeTzTIjKXk+uoiNwsi/y4WyHsNdy0MDOhK8d+9dewquTYo3HGWbUFl
	 VWmHz8XeVaHIEqtcsbEi7moZFjfqSUqrfv+510uJToP5KOJhPQCQCYSVccfdVX1rf76fi
	 agEHJ7+yY5ygCJIT2/le/FjWNXTRIy/v5LUJkv5zeu2TcONy0tR0hpxoiIK071l46OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026699;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UPW2eNiQvKGl1ch/U8tQOzmjrGqxIVIm6oH/I2M0TUk=;
	b=DGgkeYvuHnRuOiXvpN+MQPio9403HPl6gv+N2DmpVOBY38UH93Pk0nr2HGhxZWME98xe
	 oBv6jHAOvcEg888onwT+2hDddIEcqt38LYapeGhel3ouhElVCcQRj5nzLjmKHV5c9SGgT
	 aqd33AF4t27BqRj2iahXecuUicYq07V56yfDGXJZEWJTo2CiB62tF2I3JEHGEiRsjuTai
	 eKZHW7Bh3r5Ai9Nx5DAyYaEI37BtO1shBUrq/j27YZgsEBEJW6TEleMmqKZORMGsDlTMm
	 Ax1NxxB9C15TT+xCNsjpqwiBFmXgqnzFtOIyA6Ubb/DQ/+VuRX5MFMu46lQy0dy110w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fNi5vLcx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D65DEGlb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D58D5606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D58D5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fNi5vLcx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D65DEGlb
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HJnm3367576
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:18:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UPW2eNiQvKGl1ch/U8tQOzmjrGqxIVIm6oH/I2M0TUk=; b=fNi5vLcxR2FDzzkh
	/r7Qri1jCIau+Bj1/W6biCbJCQ+ZWgQx/5tjG/5NMDWpVKRENt7KT4v27tlT3RZA
	Qmo2MM+6heoUkvScGbSGR3+wSmC7DuCVkvS3TT9JmgTCYpq99amQdJs/3lNDqA/t
	D9hoVon1+lfrsreIq1kqZg/As0pn5F4S9YuUU53302EBvXrF+KytkwlG0w9kQoJo
	ZgmX7VGuE1+WFIF0N4CD1DzzZr5hOjpQ7AX1hcEr5106yzLFTlIGo4kuCFrQCaKl
	0v+ziWMNljX9pA6q9jTM7/jHdJs5SMAnE/j41H6LJA3XpEN+tBtsBtYnDhVNqgMG
	Mr5Yhw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyhsc6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:18:17 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495e11a684so48042585a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796026697; x=1796631497; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UPW2eNiQvKGl1ch/U8tQOzmjrGqxIVIm6oH/I2M0TUk=;
        b=D65DEGlbNn5fnW8ZKzDRnzFQaZWF6y0kHO2BG77hwOoaxaX6pJm0fOexBT1VjwrHaA
         FN7jt+9z170+WV+oGmb4NrU5M5W+OCaHmUnmYcsNtbhy6Q+TqC+8GY1Hd90FWKuN4P7K
         fuenSBqv8JFZwKkoo/nayzcfB1RxWAzhY9Tq9KpMJaX61fRxSi420Tn5kaoIAwtYIpCo
         YBGR0DqUbtzqAH1gyv3GMMbPS3KxBsvjqgU3tGEnTCsA1pkbJp7/hYydTIUbGskWHF4M
         TmqLP1co1LlYDpjhZ3JdJ6O4zqHtyakU1OMOUf43INJIJp1eHXIIWxNsdfcNeacmNn+k
         ik3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026697; x=1796631497;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UPW2eNiQvKGl1ch/U8tQOzmjrGqxIVIm6oH/I2M0TUk=;
        b=XVDfeR1YZxweKhndr17yLTf/yzYB+RdxcGQZp26gu9KMWwzpdWyqhbDhhYgy19JA0N
         hc7USKfZi2VBw3yTu4wG1he+/oyXF2+4ffnk9yJPFNKWNIA+yD5y+1pBB39wEc89wQac
         m31akUd0erc9Vp/4rWSFZ8yOPkwtx0MQfct6svmpyuugPKNe6QTPeD1aOtkd9naucfJe
         41jDUUwKV7cfKHy3ExmCbZJmeuwXCabF8EDQR7dXfNt/I6Lqugi+TCG4D0TrUF5mhheR
         qPTHswjKYyFdNuetbvIyX6HOlqa80HddNzVToOhtpEvyGYO2uXPPaU2S59pCMoFd4hkr
         Qmtg==
X-Gm-Message-State: APuU4Z+yu4BnwVmzCCRgnCI/gwYXBWesRjgtKjdV3A5SO9vEDrQgLQGW
	96+szDhbe7nyHbQ20SE4r/TcR6kMz6HWNekKO7pa129hurldKrEDWeEanoWAd5ot7eSeIDnLuPD
	2lTdnWuCw0KbnzYV3vpv7r3qz5gj320xLq11n4v+pPBmd7wlhP26biWcDmXMpo0kyiKv74IAtfn
	Lt
X-Gm-Gg: AZFdTZerQrwYjxOLyks0P6vIPlL/649f9yHy+HzMd66RiM7YAlseR9P3ibjpOBQEMRO
	rWbQW7c1siF6FfqBwhlyLO4JpGbOsoQhBzym6pqpJglGPRe0ZhE1TQizgQscs2e5+SeyAtt0BDh
	RUkl0XCvEWewwN0ptxaCbx6UP7arBr8YtUNcY99T+s07vw28wSF6mL/zdVypsMA28v3fUnfF5yY
	VGZB1j1jdt+gGDxGGjQ3ynSMg4hQBLgHBYLPQ879wiJIkOt3kC9w7Q9CPm1oPAiZwt9b+iHUO8i
	8eJcGeMCXEfcBu0K5V9xfXql+hyE87CobwcfrJ0q6a5WFLqgAoizhp33ATv8Fn6p5H+QseX/mBH
	HpMgHyTxlZWt+NfWgNBTCFBRz6h1Ndy9K2b2wLcxz8AoyQBEbO+Csp64EYZ7zAflsP+/UvBY=
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5505916685a.0.1796026697116;
        Mon, 30 Nov 2026 00:18:17 -0800 (PST)
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5505912685a.0.1796026696620;
        Mon, 30 Nov 2026 00:18:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aeabdcbsm1121585266b.46.2026.11.30.00.18.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:18:15 -0800 (PST)
Message-ID: <a1be0112-fe1e-4b50-9015-9e28916bd104@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:18:14 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: mahua-qcb: Enable UFS
To: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        nitin.rawat@oss.qualcomm.com
References: <20261129-mahua-qcb-ufs-changes-v1-1-776a9d69ee64@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129-mahua-qcb-ufs-changes-v1-1-776a9d69ee64@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX/hqCJqLVNbuu
 v93m8LQPxWgT3ISxQ2UqA/kS1o4haZ8Ku7/eUzfyw2tP8+MUsW3dzJnIzKWtbk57y92dhpD9Ulk
 IiS3z715H82tVPKXM7di9L5hji54k7K4o1bOS74aI7Cjy5J8qkqrahAcqNMBJ64MVCwTR6V+bMg
 CSeYnDC+IJoSFOueoUFyzG9S6t6rnLiRhlHo3KR/VREdmpO+tky82unWvD1RHQXn6FozCVf0NUq
 pblqzxxmblmJ0iMufsBdzKwwJLeFmL4JPt+1QV4TMKyvOyP3Pn92+NGph0HjD4DjG+YEkfy7tOT
 hquf3gHc5lLUfhU+n7YU3dPgksI7YwRVZViVK4IelQRAGsXo+9+GbsYbQAnpoXlOcSvjTy8/POn
 t861lc91oAHPR38s/Em7ZlTXTY00yNTE/A8UOdDicH4kfrq5npo/qOZ5Oy30vys1GH6FtI9qKiE
 v1N5U7YHYCOl4tPs8gA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX/pJfy3sKdFIA
 kyVguFa0lxxXgodA8fUQ0jM71CIKpg9orx2snwwb+nzspYBZSzp3VnIGTI22zrJoCoC+bfIIZ4c
 vhM9ukmw5kid/6vSEwN40LOMU2LztDA=
X-Proofpoint-ORIG-GUID: SMfyqQI_qXIQF1QhwTQq7MSYg5ad_D7r
X-Proofpoint-GUID: SMfyqQI_qXIQF1QhwTQq7MSYg5ad_D7r
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d3149 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=JRsHcJSexzy3RAu9QJcA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300032

On 11/29/26 9:09 AM, Pradeep P V K wrote:
> Enable UFS for mahua-qcb board.
> 
> Signed-off-by: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
> ---

Why only on the Mahua QCB specifically?

$ head arch/arm64/boot/dts/qcom/mahua-qcb.dts
// SPDX-License-Identifier: BSD-3-Clause
/*
 * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
 */

/dts-v1/;

#include "mahua.dtsi"
#include "glymur-qcb.dtsi" <----


Konrad
