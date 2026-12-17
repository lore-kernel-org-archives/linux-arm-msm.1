Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514932;
	b=FyPpEjfc13YsN+riY4girv169DqT2KUtQ+2lyI7eXeOH+vkIhyIFAYt6TPNmQi7l35L6
	 SSFIyudYs6s7oKMDIFGXBORZet484yfo8yR+91GAbiwniH10vLisHZpTyiRu4XlhMKKBn
	 6PDbltGoE3waPcomUkGi20l7X6Vq1Hes/vLXO9zcdkhBd8jwtZ4un95HcWD9Qcdfzfn+B
	 bUzJqRGQCp3P0RnRVcatI960xVYwfSq4MkmM+t+q0dd7VT23aar8f9n1h7sm6biPuPhGQ
	 7EZ3B9bw21U9AOktsbyl/8/ScZ1SU9X2DbAOHZHMbq0Uwjiu1JOTNq0ReeBIJjJYEYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514932;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NhQNc+3Z28CYIPPx7BB+k6LPfAVFKp6099a9kL6kWp0=;
	b=RCj20DCcsNznAoKWHdkYcJI1aa5JZUwZef+BgFAR8zcwpdkR7viYIftLjtZxMuapggqL
	 nSjV/GWVpYyync9ibOgMRE2fxstAsNo6BDE9P9TU5g/igroGg2509M5jO3obhoaalk5Q4
	 8z6iAoz1YS7fKE2a/YbOi6YTNHeV5NR/yRdqmflE9WhidgzAf+KwXrAv10iA4dikzPJtx
	 Rv7La3T4qtvuu/ao/HKwpFr9rMhwqjfejZD1+jCqzQScL/GD6GeR1ZkHBdHIuukFoPtkK
	 8ZFVSje37DjcXflksuGz2uddDK6gjoRfpx7bMEdON5eaSZnr52mmX9oE8DWJTNr3/bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G4VHVNzG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bJnPxXXn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5FE9606A69D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5FE9606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G4VHVNzG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bJnPxXXn
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQWWm1937717
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:42:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=NhQNc+3Z28CYIPPx7BB+k6LP
	fAVFKp6099a9kL6kWp0=; b=G4VHVNzGBnqs1dV1pqG9pCALHi5Cyvj8tuw7qJTW
	hSZkkXyoGYqpYTGayJuOwV8R7nqoM8KNjEb829B5pyLg13NXw9M2alR6VIGH2PTH
	1ZbI9D568q6Vu4HoyD0H3pRsrZQnbpTlT1zcH+yugjhPoyCyklC0gb3/1hDFXJWc
	clEwpE5zlRx3ANrhTaC1p08SeLut78tMfEodq06IIOAkvBdaeepdpCgPLCpOI+m0
	Qq15V4P8SpOqECI6BxqtCiQ0I/WLi6ycghPMBW6MI17/OvqOOwP0l1t5nbFEZWTk
	h+ffcjeQFhSmuLRV7sVVJuKT1jYrYWhqYsfrrGpkZw70dQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxstx8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:42:07 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dd75cad546so17499137.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514927; x=1798119727; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NhQNc+3Z28CYIPPx7BB+k6LPfAVFKp6099a9kL6kWp0=;
        b=bJnPxXXnlzfwFcQWdtKu5dTlaOaWzS/SDqQ7gWn2kRTTXZ6glWjH4dIjQnRYirRRe8
         /AfkChKwmkXmQPJgbosdX7vJvHJjUu55Vc+Ox8arARK79bCBDKDWgbeNQihST/hxE0td
         gXxGdz5PFlAVVZPFa2p0sWgMsdaC54GlZqydbbE8XwEAK9wKtDziK0TvyP35Fc/iF9Xu
         313M4eV1C0VRVNr0aGUIi24ehR+HklL3CWhM7eMJRQ6kEdKWdgCwTbBgZwTUvGUqEfnY
         xIE34dIsSPzxkV8C1jaEM2CpTpGFVchTj6h95J2RP+i0ZU61Q6Nl/8nEI0tb795IhFhT
         /Rag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514927; x=1798119727;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NhQNc+3Z28CYIPPx7BB+k6LPfAVFKp6099a9kL6kWp0=;
        b=vwDo2IPcdTuWaNJyHxDYsZq7y2hVZs9AaKGui9dmNbzYLD0yADSktxhvblpaTvx5Ej
         E5XTeCKg5XHUB2aqqWfJhzSsx+puA+T08w8GEPYx2DEW9ke9Y37sXJEkpBKmWIVAhmzJ
         ZfBH2IdAhZxRpCuwlrBh4q2s0NFvI1gifpjYCwQ8aYdc2G4tppeF+ABp9LE+545q+mUw
         izbJ0zhjet9VXdgpEPs4vLWc84EGk0WNtnk53AEV6AdleAx6y24OnOjnw0pTRCsSzHN2
         XwbXd5GaoWy+M9z5rEvz4uz4eeFBV2o85sczryTRqgO53dk0f8t6qsyJWutO4TCnm2gC
         ZOKg==
X-Forwarded-Encrypted: i=1; AL+hErE0auNhfLjR68mailrWKAH+uh8HG2/wOwqmtvCR2mowugbGPhZd4GpXU7khIxnFYnJlcx8a0ZZ7mZ336Qz0@vger.kernel.org
X-Gm-Message-State: AB4q+uFnnOqkI4cyY8JQolIThWpTDQ7Rmp8IJxo3c2fM3/0yFA9rCWcJ
	UDQqplyDQk/AmkLSMwA5gR17U+BiI0VJ9RKaXBTQRpJKDYNAka+oXvIEGz4Rm3BdshDDnThXISr
	H0g+JLKg8ALhC6GtNJK1FwgosXFzloG8HNFZ6Qp9eJNgQPlbuM4UC4U1+k37lIBAPGqsaIg7BnO
	qX
X-Gm-Gg: AZFdTZe15cISaDbLyjJrcTuZ2pzAhqCFxXFOF7ccFq17XRlR+YCHGQvnty4kBs4meHF
	l9OzHlKwt9YvMHYFoiZEc4s4rZ+C7AhLkq8wKx7zjy5r0f3LuOxGLgvVliKL1svn9Bn5zie3kEq
	diWorfz9OXOYfLNz4fpD1yfPbsqjL5YyfAJUZCIiuR588Cd3ShzQ9Z1yw9YE9H7GKHVoaDDgOMD
	iuJ2KEk1bG0Iyb4ikxky11wDr1jB7XEoxPwIuyTO/SwnYSfWKFOzadYFDR3luRX8F3cRTcgomrG
	C4Okhyp+NYk0MM0+XvLtUukynisFteJYCKjFf6MY3sS/ZOVJj1wZKLQmjWJUAmVORt08b2WdjEp
	mlpV5wpwkbZlu4Los5jgq/k7WTzJJNfNvgnZmGpmmm6Kw8bzEqlilxQLeIO9qVnwGhiX3rc0Fc0
	jD
X-Received: by 2002:a05:6102:6a90:b0:7b4:bdf5:9307 with SMTP id ada2fe7eead31-7dd6c36663emr477214137.30.1797514926653;
        Thu, 17 Dec 2026 05:42:06 -0800 (PST)
X-Received: by 2002:a05:6102:6a90:b0:7b4:bdf5:9307 with SMTP id ada2fe7eead31-7dd6c36663emr477202137.30.1797514926062;
        Thu, 17 Dec 2026 05:42:06 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm12179025f8f.43.2026.12.17.05.42.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:42:05 -0800 (PST)
Date: Thu, 17 Dec 2026 15:42:03 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/12] clk: qcom: dprxcc: Add support for Seca DPRX
Message-ID: <yij44bw2rmgwgx6zwl4kynlxpuutjvjaomcwtx3ufyb4ihtuyb@jp5jnrvx7gop>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-2-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-2-9ecfc2684fc9@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23e6af cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=WQaxdvr6B3WHgvLNe8kA:9 a=CjuIK1q_8ugA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: eFn9sDN7iRtaznLxCALyhGMs-KBf1ybC
X-Proofpoint-GUID: eFn9sDN7iRtaznLxCALyhGMs-KBf1ybC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX1+Ybvga1ntID
 3AFNGy2yy22CA8EtvtFaRRi75slnXBxA8bPURcXBc5Wy6nuBSTNu1hrpkDYFXq0vxjKwGBEc+h1
 Up2q8/6UR2vqPva0xCsB4xMd5FSstkBwl4sn2SjbCtPJTVMYMc17rfO2WT4kuIDeAQNh1ewL9D3
 wZXR6MWanE/rmXwo69ZYfEs5wf+UPzC/LRGyL7WvdoWX3LVV1mWX0MItjBs+sfqwaZ00+XsgIvB
 7JG9Qrc6GqjVf387i1jNYF4Cic9rs13FeaQUVzg0GGvRlIbddeoQKCqL5UJctDNHyZ+14H+A4U8
 ShFKQHW4kBR0j46015xMLJ+xe7XK9USk3ExM25EY2tvLUeGR/sJAs4cKpRH3/PHEjkhY1LlWc2g
 PE0XP3TL0Ec7PlX2D6R3TOtnbuDrTVWefPgjtyN9VJlSTitKvcSub2uFT14GX38BxsjbFewrbiK
 I7vZlwW2V9eMBrQ1ncg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX01sfFxZuiJ76
 jLHYgVcmn/QCoy551wsZoSZklcX4an+yEF6MWR32WhFe1ZPKmXob62sDX0QE7trHJa0Su/DT80O
 pQ9qEBBmN0fdudOzHEj0VjL2FX/44mw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170054

On 26-12-17 09:26:04, Taniya Das wrote:
> The Display Port Receiver (DPRX) clock controller on the Qualcomm Seca
> SoC is the same IP block as the Qualcomm Nord DPRX, sharing the same
> register layout, clocks, resets and power domain.
> 
> Rather than add a standalone driver that duplicates all of the identical
> clock structures, extend the Nord DPRX driver to also drive the
> "qcom,seca-dprxcc0" compatible by adding it to the match table.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
