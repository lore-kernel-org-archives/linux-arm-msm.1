Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253067;
	b=y39eKn0hw8rEppjUYOgy4GYzL6w1ZRLrmIUr0szc7zNWG9Tbo/oPblzeDbhN+JoEqhAf
	 BOlwIQUcX9ZVmvj+IOExpyJGYZXfuhxtEuMJOYYhMl6izPMf+UK9jneXhGDaUhCJymJjx
	 +2POFfQIo0WDQFTTWsjGN2pJEvF14LE5XdDXH8mQiSkC1xs/6NUTamQPAjQvIV4nriMHx
	 Sx9LWoLG0ecdl26Iu24Lljhlz3ic2485ppBPE7+OnVByiXoaBGH5APDy0JgUBaWNMyFHJ
	 1AaDtpKmXyH7Q3Nuy3SskmGWfrHwO3Pw5OxoaNE5fY1kG3yM5UzF+Le2MA0BiBmu80A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253067;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+Bj+4evNLXg6oOEDAyEZe9pVPb7y9gPVHdrlai9+Rjk=;
	b=1KETPRd9JIIHKM5s7d8A7F8NWptK7Q3PzSivaHeINOzIrmmDoqGYg+rM2H1jkycQQIM8
	 WxUsVqdfBKHFT61tZzet9wVzeA9Jn0PYHdmxP6M4bAYJWGXtsabzWQwFJ39m06LDaxRtj
	 0UEYyiIgeMjqmzQWEoEohXAcfRMfRtEFvp86z/kRUOD2vzCliRUQnoMpTiKt2og/XGmxZ
	 v4txQOV4eDpgC+EG0pDmE6tfQU7y9IbbX9LLoDvLAIorzbUXRp7M1QUlEQb7V82rDQIyj
	 JcCOS99n8Hq4Vb74HCAS3LaWIetILtU7XL+daeFh5cpOS75qoq4Sw3ngnkevqo03QyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FO4bRkVI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iaTvqytM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6C1606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D6C1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FO4bRkVI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iaTvqytM
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHK6n3307659
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:57:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+Bj+4evNLXg6oOEDAyEZe9pV
	Pb7y9gPVHdrlai9+Rjk=; b=FO4bRkVIv2aJMeEnvzMRphbBkrP3KLrCyy0HjU+Y
	uOupObGJUiOKJ64OHsz6nijuNNixxymZLFZZtjKyy8PTKal7SA4SLh3t1uUU08SU
	fNww0SlgWCdmxyAgGJ5eXav8pfmaXzgdyfNlocVugsbo+6dQF0qaFSDsyw6vaxsP
	UjO4oNRTvdWk/ruXbNxXpzPTvOQmnQr2C0uUa7szwKJzpARW/KwkjS7BvoDqDJws
	Z1U8gD4AO+qNQTR5qLv51DtoarG+oF0v6rV5SJ2xpxBTnnn8AkwAdQv8/lOSY3LS
	U6XCGb6sIYfDZXOITNnpHGT26Cil+cZBjNFJlGCZubMJ4g==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98va3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:57:46 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923f23c7782so52745656d6.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253065; x=1797857865; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Bj+4evNLXg6oOEDAyEZe9pVPb7y9gPVHdrlai9+Rjk=;
        b=iaTvqytMOQuscGAhndv++j5dNV2My3b1XyBA7jx0lVlqvU3+NCN5wdfKR1DsTkSgym
         30Bd3dnRcWkQ0fT+mGxXHMVBptn7Mf1+faRtNxsqehF45b6uhFirajutLX/r/aXd6R1A
         KaxEixh49UdBlm3fEH5uN1f7NU8M0UVOmhhCApyI5XDPnpjvMH5w4Rl3agtklcdSL7js
         YURof1Fw8uFYNnlHkxAh9zz+OWh7BG2Lf3yL1aUxAA7ZR0zJEaISWz16iOzr/4rBHK+5
         SK35b7k4nr3abQOXQnotCqbQPLq9FPHrm5xQ/u4uN17SP1x0cyZEB1oMWfaJzhMg8+Fr
         3dVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253065; x=1797857865;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Bj+4evNLXg6oOEDAyEZe9pVPb7y9gPVHdrlai9+Rjk=;
        b=nWn5EgFKUVDwo56P9fiXpDn6nx2y35Baq7i0tO0SoDXxMj89n/5q+0xfiiHFjiXamg
         vy4oYpAcEt9LfJTK9O45XGSASAJe9xlxP9TJ3A5q/ZGVIq8EVHczEp4f0vF6mJMDPz9A
         WeTbxjpXoC82FzPNg7CEC5D19nNfkR/DJ7Th307opc+noC7Bo/qHxd5Iif3qO2qRM5tH
         XmiBAXZY8K0eYtmS8lheZY3J0EwKjJ/HzXBY0jAnCwCkzhwXUSWZf19H3h3l5ix/FHld
         MSE3tS0q8fOnVxzuS3qXyD1S6CQhr1qmapNr5WMWjJc4xgIPGZ4L4y0q1wSoo2wFbteP
         roGQ==
X-Forwarded-Encrypted: i=1; AL+hErHdQIW/oqPjUYBIGAbILGymn1nQET1r7SvIPPNy9I2CP2oYm3itmfU9zrVRfQMuhgCcz7otgm0NlWjeEXht@vger.kernel.org
X-Gm-Message-State: APuU4Z9Wp4+227ezxWEbpFzvN7WmT6zue/kIV8GJ6GLlWKJ1AG1Ty5F2
	ozTcC/ua0J11cmFKEMhRmMXo4M4KnipZ+gIcb/ej3oh3lQj2L+G3nfnhJFzDaj/vkTxMlPGn/M1
	ZBNTnKTYGj0bwa2O00dyOPw/ZzpQzhbWdiYv0Zp2N8lVN1vTx2PS2SlzCUHd/6txQbhUA
X-Gm-Gg: AZFdTZfxtqmSaS+VZrxCck/CgQZ2p9w377MUmfAs1FPlWBREhJewy4y+FQL5RlcVYJI
	/+EN+RQTeImX4oK/En9vp+Zs2K6liZwHDDFoaW5S2gsq7eE1t3u3quZWvN6ix981dOIFoFEhDmU
	bGw6HhWffUJkgd7la581i/+VGqmmFcj3bGbUfPh6aPwvkYmVD7dTeLuCEegDBnxg13XbAP3Vr6q
	YV6WlhfjjQ8xjLbZPsIs7tUJtLH+rjrL16WLVhTBUG0r9MXec5TXd4hfz9UyBppARQl5kYKUgV2
	UYXzyrkLd0hG8WCcIYrlaDGAulg5jagIRYbku197cJ7TAnUo7BcVlW1DAattlFSpo9IYVpBnyFl
	prkwlJCjWrLsNKlQ0FHBxzlXTuMLoWRwoGIaxPDe7Gb1AItKd1AVyeCNCOYhbkMGkPLlk7Qxjkw
	==
X-Received: by 2002:a05:622a:40d:b0:560:20a9:723f with SMTP id d75a77b69052e-56020a9757amr61616251cf.73.1797253065267;
        Mon, 14 Dec 2026 04:57:45 -0800 (PST)
X-Received: by 2002:a05:622a:40d:b0:560:20a9:723f with SMTP id d75a77b69052e-56020a9757amr61615961cf.73.1797253064691;
        Mon, 14 Dec 2026 04:57:44 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d2612easm10396132f8f.49.2026.12.14.04.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:57:44 -0800 (PST)
Date: Mon, 14 Dec 2026 14:57:42 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wangao Wang <wangao.wang@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stanimir Varbanov <stanimir.k.varbanov@gmail.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/5] arm64: dts: qcom: maili: enable iris on mtp board
Message-ID: <s5qi5ivnfrhzktcj6vds6eeyvaca4w5vm7hehieubysfobah7d@hwatp4pl77ma>
References: <20261119-add_iris_for_maili-v3-0-d47d047a3f7c@oss.qualcomm.com>
 <20261119-add_iris_for_maili-v3-5-d47d047a3f7c@oss.qualcomm.com>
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
In-Reply-To: <20261119-add_iris_for_maili-v3-5-d47d047a3f7c@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fe7ca cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=PFFbzcrH73eprBMZM_4A:9 a=CjuIK1q_8ugA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: GTbnis4wH-Z3mGen2SWDxWH05JA1Fdkx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX3wEIlV0e5d3F
 kKC8YoRGW1E2qh/1kW4wDnRY6wmqeKiLNpHIVjCDVNrZhXWcF8uQSBuXJ5T+h4qICvqorOvbse/
 ePmTdpwLiBIA5vAg472AsNGhx1xaVW0E09M2KSVmoVVf6lr+bgG+I+1C/IqipgqPckqS/BUiTpM
 9gMMBiPacAKkux7mgFHyapAZhN1Cb9GcjE46XbLVuhEjwDK+fYJwsG/UEU83ICxlXq3q5B20Vsl
 ICNfljrNMm8K+nzOzFmINpioGMHDELQ+sBh3BQe33PNAAcLXVtnBWaxQpc1dbVZGQf3Qq8zpAeW
 AUOB3nRHCJpozNWfSJqhfrFFxreFMua8g4/V2EuLu0xZ6k7/U8Mf0rQkqIINTiFo2SP3Q9U84Lt
 i7yRM7BwnJ0XW96XlGQUHc3T31VAE1a37+UKKVmgEKxJa4s6y04k1pEJpyY5+o7r/5YAactMKmx
 +JVpbSA4HAkAg7BOWCg==
X-Proofpoint-ORIG-GUID: GTbnis4wH-Z3mGen2SWDxWH05JA1Fdkx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX5WVaZO95KCwi
 /FBNUGJzci6eyayo8mO1vFybzzkS8ESjVE1Ta8NcM3rEgKmo/9XymDcLAvnTxHyAjk6W0Ri9Spd
 MTeFuUJZCIq5gme1Jxi6na28JbXQZ8M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On 26-11-19 13:13:28, Wangao Wang wrote:
> Enable the iris video codec on the maili MTP reference board.
> 
> Signed-off-by: Wangao Wang <wangao.wang@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
