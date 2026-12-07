Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647695;
	b=QoId7zK7U8JXP3ibijTmVffPiXdt5xYccPuoVsqZtYEkL35Eidg3RPaXNB7VB594tEc5
	 +mc6Hbb+PQSJDffuPpTulAh0uurtlLlC9+Vnh4d3AYxjIvQiiIk6sLZQMPwryQ0d3jnVI
	 dPskexeNe2h9URx1tzWArvXpiPN8B2dsj+h0zjqBEuowpLJ8F5jt0FfNZ6GL9LkuXne6u
	 kwaR9Q1gk/Y3/4J/rkI76akieXGH5Wy3lbaKdyZnNBQHprO5m8I4rQnsJ98sYpam1s5b2
	 Mjf7k6JCMqaqTzhjz7k86OP9EdNXHRurZ+Ob5Ig9nblQRKaYHv2KK/HwqDbeQloVdSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647695;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JGehWTGIsz5PMn+gsuFw0ANweZbKmXA3UPLHze2x8Po=;
	b=t2+ahu6H0pJkc9ubH0EMPdQpmKV7rW10cwB1+b8j0cA+n4RjHKYYkj8bU8oPQ04WVEJ2
	 R8x3jNprnA9dCqW/pSOtSmN+nh+NguQ/4IXQHPJycemmZNEjpjf3VVQ7II33pM3UtqeK5
	 n+FlazfOZG6h0keWeRfCK5Uwz+9qlTSres3dBGvYiw5hiaWgXHLK1MZlyIbtwpkNj8/Ky
	 sfs9I8Zq20biP97IhOOeH7hrQcl01KzdJa9OCW5ccBKHljEi/1fCcyL1RXZksMAMiIBRD
	 xzMEn0Ah/6PeMLrheYz9yMNyEescJdOWxX1y7SQvBCveoVgpEYrw9x9wrq/YHeQFmWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SIcOg2Ti;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVCNF6uR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A31D606A33B
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 12:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A31D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SIcOg2Ti;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVCNF6uR
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7B7oLF3530075
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 12:48:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JGehWTGIsz5PMn+gsuFw0ANweZbKmXA3UPLHze2x8Po=; b=SIcOg2TidJhgrkzT
	Gxhoe21vpVZOc/DKtc4++ix6MXEn9+8JujlS3tTrSB1eCoEPXesEFU6X8xSpTwd4
	7zj4X2j8ML49qP0V/eZfG8TH3tUlmC2GMVqYt+NeEBXu8HA/sjmNsQuLWdaCzL4u
	eCpHqGMMV9A5TXBlP1rD7lS8UZkKkT0UyXod8JXd5yb+DyqEYpYOXLFJksuPCaDl
	xOd8YAroVeFOfGSHPf8phlPiz/4SG9i/u2A3m8aKP6DJsXV4ukBjl7lVWeA7hN3C
	mlMttaubxov95eUn+17pKR16SOFK3ss33int/U2angybFx5kbd/nF5xm38ZpZgOf
	RX1oGQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh0edd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:48:14 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53635fe2335so5239311cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647694; x=1797252494; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JGehWTGIsz5PMn+gsuFw0ANweZbKmXA3UPLHze2x8Po=;
        b=FVCNF6uRtzGWSWax8ek9P3t7xtC8fsb1mZ24tu2hCoDTVVAN+B/wFCPmLVHBItIYIC
         FAspLIin4GsYqt+jsFld65ozk8ojvuYZ0vrFCAT7TEK9fkurRI6vI3+o5DU6b4qXLsJa
         vc4QWenspMYi9vLdlkuBh977poVUNcCV05yRrLcKTaCjYnukLou/xBhQNFvGTKz5hIKC
         ov4N7AM7VhCBe+iNu49jrxohbbZ9KL7I8yLn/u1X+XeqwjgagMdrqsNMgorJn8e6923o
         4Wyr8X8Wg4V7JxWqJO2kQtNsdz+8KF73g5IArNiEQuFW69YveIY7Qmep5913wTUCtpwz
         GT0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647694; x=1797252494;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JGehWTGIsz5PMn+gsuFw0ANweZbKmXA3UPLHze2x8Po=;
        b=JsK016aL7V5PlHKvUIDLCNwy91Ru5eCT+ubLye/qaH2Z95fdsQ8yGC7vf9QPcf8ZPI
         Lqm31syhhRohaeg0seouZ1X5+CU9z3N80URArDGGSjKNvPlFr3EIOYPsSQh6LG/NvGT8
         By1kuRd2kF39AsW9jpqa6CGLC591fgVCSUn5Yc1+UcWMfWT8/AYYHJke3y4siMgue2R6
         KGnO44DvJxVqRbbYK1PK4CuM1FETBnbV6DfM9XrX3D3riJZSopSljRaP3hxEJ2T8g8VG
         TxaJhSfegAHjWkZLpmrgBYjIoKbUilAOHfqxXvWcqe31C3VcRrgdRFcA5lMpWuNCHUim
         dhRw==
X-Gm-Message-State: APuU4Z+j0qea9M4zX87lhNlVBPiIzMnDwIWI+6LSQ8cqtR+ljZVCsavu
	fYwx4nkT4WTIt5Y18at+j3H6q8ABXvWm/8ilmk01G+R/iFcGIpQf7Y0CjPc6P6lh3y7Zd+ZguHq
	5zGfLOCGG3zSDkk+s2Yfzx6vCM/Hlsy7Mu11H6c68XBhJ/EKSphQzkH/DRtH1lqr/ZNL7
X-Gm-Gg: AZFdTZeOlg5RRNtm3nNE9Q52rBBSkOIDGd9ZtlQkZ8YI0+6+wZxkZX3uO1i+6OM65rX
	Jpt7aGZ8eFmTXIuOCPHfuqFIYkI8iIMA2Rs5XwQr0UOrXfKiAluy1o2xjNnmI5nG5iJj1ORUB9U
	ApmHta5m33HiFq/rlvv2JvM8TXUKhikoJre32Oo2AYI6ivF595G01xll14j+jP5XdDjYIXP6UPt
	9wREvKsMs4//xpMJG+T4itg+mqrt4FB0K4tPi/AEmvYRjyJJME5iSzLZjMr6D55tyNo1GBYuB2g
	vDJsgL9LajwjB37O5Jfm/rU7Gr3ovVmYW+RqBiKAXEYqdAx0oFqifbIlR868Kp8iPSCeu/CMKC2
	cqpKffV5s5pM75zHxugHwsX6Mn1W9nIk/P4vwrTegF7UgNinVofCcxK33Aqzgcr/LN5ujIA==
X-Received: by 2002:a05:622a:e614:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e46018f5bmr105142221cf.2.1796647693760;
        Mon, 07 Dec 2026 04:48:13 -0800 (PST)
X-Received: by 2002:a05:622a:e614:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e46018f5bmr105141871cf.2.1796647693322;
        Mon, 07 Dec 2026 04:48:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ffac1sm422244866b.52.2026.12.07.04.48.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:48:12 -0800 (PST)
Message-ID: <f8290ddb-3605-4b05-92d8-d76804f5351a@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:48:10 +0100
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
Subject: Re: [PATCH v5 05/11] soc: qcom: pd-mapper: Add support for Molokai
To: venkat.yadlapati@yahoo.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261128-molokai-soc-v5-0-144801dfad7f@yahoo.com>
 <20261128-molokai-soc-v5-5-144801dfad7f@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261128-molokai-soc-v5-5-144801dfad7f@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: OeHEBHE6w82eDIc7LR9uUrZe0lILF7X4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX9oFeJ7Ru9TaA
 VVhjaTz6VUHxnVXrttVaW83x5r6HRM3KIUM/i7Ozrvm+/vSNyAGyJndicjS+/QgRXK+djjQ4zdl
 VWsvpbXHO8ydoBmYyYfcFooVd+0GMTw=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b16ab0e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=CjxXgO3LAAAA:8 a=EUspDBNiAAAA:8 a=JMGseMpq-khxAYLMNQgA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX31FMponkvcCD
 cgC8BDxWX2tS9QV86I+IyI95BZSAt95RSHDCEPkuU3BKs3ryWwHuUukgrCklamobzV+ooQ2VkoV
 Hcq/YnjWV0k4aYD6bOp03DtQItuCoYXauYU/1ZY28gfhaKc5snCaRaIlswT6cQ9Sz7cdYLDeyut
 S1V7ryMhPj4Zzmj9WIjq65IyplLdxrPiVK8KCY4wpSUDJ8atU6CosmETat1XN1ncSJvkJR5E7UK
 X9M1tzTNedqp8V0vPRqtw5OxJmmnGrxg7kqrnAUrfHDSurEOpXw5pL1d1zXVpfv0dK2Fxa2BqSZ
 USm8+aRh8OiGV11qy0l8xcGyemIvx4wUdywjduDoocOg1L9s/3wztKRhSHS0hsdtxaXsNxxkOLm
 KsycoGwLV4MKwQlqfTCjcsIfJIznpBGndQ9U+HvRdnSN+/YAkRlPO4uStu4zckWi7c8no4F4wMA
 Fp11X8OhQI9eQUNBr/g==
X-Proofpoint-ORIG-GUID: OeHEBHE6w82eDIc7LR9uUrZe0lILF7X4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040

On 11/27/26 7:39 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Molokai (SM8845) has the same remoteproc protection domains as Kaanapali.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
