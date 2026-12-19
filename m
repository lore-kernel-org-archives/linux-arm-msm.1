Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679275;
	b=D7GUE69greUzYHGo9ctr2xUMXdf4EQO3JhW4CeUT5qww6/JKw12xK4+YOXGJLtNWilUo
	 H0fdz48LrNWJngMnQHpSNZEYvQvyV8aMHVia0DctrzGCuHfLZdHq30GffZlFuPIMfDjQY
	 trJikL95zERtt5KoV1YQ2idqvcy68zyF03Sq14A95Np9eB+8axLb7JE8KKGJKaTMgV8RV
	 u+v5VOMYhP/i1HeJfd5Uqs1CbGU1r6uAF4ml2eqKI71LI2fUjO0JddeTRZlKNVz3GxDye
	 tn25+9S5GXg/of6JsGd85/AZM0UY43ysdRCjRZI6rLF00rPc7jNagl36vspEviDZ6rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=;
	b=s/+hTEPNGH99QlIBcIRPsZ5PiyfHxcBl7wFUNWg4aiuJoczllxvl8hdeEEj0c/JhRakT
	 YaKGMTe0L8Nh1Gk1fjNwyCN7xu8lm+LKDwinxQhwYygmwkAy9AbiXs0o90Cmqehprh0+2
	 EfZZPZiYO8E5lKs3ZaDWWCckWSAT3pJzq/biyrfVjVY8v4gi4ki7m3uvFZDirhIe833wS
	 0RMLcMC/xQGdJI38xFXYZhlPfGbEdFT1tx9PyX/2l+wj/LlYAmarInfTtigU5LARapaBe
	 /CUnXlChqwavopvhCQxNPbVKsq/qUmiDJTJnQx7ZW0+pfWb3sMhJJov8wmn4j0h0ahg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lWtlPF1K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZlWYPJJW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD992606A333
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD992606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lWtlPF1K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZlWYPJJW
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u8hx2132633
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:21:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=; b=lWtlPF1KnCmW4w/m
	lqTVxvfMAl/yJOPvqNieLdCmHlRZcB0sCtVH0vyzx77ikkzCEOC5lB9uvoHUonvv
	9I/h0zZFYPTcTeKI/Rf5QCX3yMfyccAKvKcHG6TGTerSZeQfCSkTZqQvTqm2ul3u
	pxxT6PS7ce1WbqKX1ljBzDteiKPdwxeZnuESsieFYNdXAdkOhbQfe49KZlCTKaeP
	N/lbDfzsCtkpUvRVqX0g8rdiU0SAM6MeGWjfu+Af1ocRDxanOuqsa0ZcBoArGQFF
	CuJcx9Nke4iIr4yxOU2V0eBmFwPS0iBDSFnNRcBbsXGOSy+g6mAOTTGFK66kNBKc
	9oHmhw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9ns6gt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:21:13 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e8dbc494bso70636085a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679273; x=1798284073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=;
        b=ZlWYPJJWDAQSDzffc/vsKQfAZpWHULA0YGmDwLpQxiXXG+194n3F5ybyfcPUxjGrpa
         LGVGoKwoc1kQR3kB6estcRPIasxrbroogCz57mBJiJG3a+AQyoz6oAfoS0Cka5ium5o3
         EZVKzA/yaSunWSzvyFWVH6g+oYr95gD/Fzg3TGKN7mNY9Ulmv/YlCSZ+40rRz9V4L8gh
         op6fuNcYNATU2imUvmd5ds57KotBhW1XKpsOReLWS+D5PdZHlwyC8W1QrpCWAzMS1Uje
         a7bnuWWmV3LArcn5shXzVi5Ujg9w4EcpEGVcIjuLbSz5Cz90h7p1cCE/IRIqAhbtd8oh
         /Ahw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679273; x=1798284073;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=;
        b=MJZUUudaFPRk8VNURKraq/TEXSJcKVBRDx6W1j6PvQe/P4LMiRjWcGJ5/F9TLKRJVy
         FDiMTbudXouJ80flCrwuzgChtMUjifHWLMYmH8gf4XH/a3ar7DVaIxQ3FjWxD41j1aPq
         graeseNJ5duloNs5jNqZ9PhCN7S+3JjmC4Zmba7U4TP7R3NPBb2U9xLec3Tthrh84+Kg
         a29Q3f7kWGdUG9BYHSPmg4e8+4WBNMI1Y7TzZOA3qsoVD7+1V5ytAqcTePVUBBEUm5Ir
         /sgOEehpUHzwsKNui8vIatm3HaVFluzcdiG0hV/DBFiXlCl56XR3sNY0s8cYoE3m14Ga
         kBrQ==
X-Forwarded-Encrypted: i=1; AL+hErEIX30bZ/vAyWAE66YQcWoOQh/XQ9a6hDXUivYJ5nNDJVePYDkJs5Xzo4L36CR9w3H9r7tRro42PvDSP3r7@vger.kernel.org
X-Gm-Message-State: AB4q+uEbx3JKC7wWkBaKZ5nqejpdpSjc9bSA1OEHQSu2dYTCrAC9WWP7
	P7WjW14W5P4xLlOjLb49pG5aQWVJ20TE1EPYJ5IkY1tecayXmse4WdUC49Vp+pCAFLv0iZlERrL
	91365CyzF2ie1ev6d4phGRD0QVkTs9FK+U9kxG8tN2sQI2dT9PdkI0FOd6BPRN1ltseGd
X-Gm-Gg: AZFdTZc0KxAk0tu3lYzxcN/08Z9sTIRzwFWxmwPD2bErpCD0OxAC1zzZOY3RIbdXunJ
	Q+7QKNDa52K2SdAZy0XByr0ExmyhoFGRgB/emu//uQnfAxEUjguut0sqBWcIBhZ+f8/WG8xiE+6
	HKYbR4Um/set6YwKjCcZwmfQvDb7+3tUlvhz1ABDnxK/lzdD//ugfYRoMSCdjvnMEhIfB3bpVot
	11PcA7c67T5EurlCIl2HqgEqoqSyuP7MiFalghb6HLT/RzVOvlyqKGcwySxGs3c8h4nDRLbCN6F
	dHYJ9QMCcxsLShM0+2iK65YjglHvQgHPvRzxIdM8Mjqbr05rlCmYt80dG9RtoxYWUXxillyClTn
	yvP50ImBfzpZrwENsQUYvmd2drZclc/nR4UiuwIWbSdFKYPGSuzassBEb1dLXFIG9WWJJViWWBa
	nQbWQgIg==
X-Received: by 2002:a05:620a:a996:10b0:94c:b6e3:da79 with SMTP id af79cd13be357-951d70c2667mr220960385a.0.1797679272981;
        Sat, 19 Dec 2026 03:21:12 -0800 (PST)
X-Received: by 2002:a05:620a:a996:10b0:94c:b6e3:da79 with SMTP id af79cd13be357-951d70c2667mr220951785a.0.1797679272370;
        Sat, 19 Dec 2026 03:21:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440391sm34062866b.3.2026.12.19.03.21.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:21:10 -0800 (PST)
Message-ID: <01330752-de5a-4a4a-80cc-eee784a79ada@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:21:06 +0100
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
Subject: Re: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
 <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
 <chshojjdefsvvgy46inisjodfermv6giyb4pcs5wsy7v7ormx6@bjrej37zexvf>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <chshojjdefsvvgy46inisjodfermv6giyb4pcs5wsy7v7ormx6@bjrej37zexvf>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b2668a9 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=hIxHOQqClWfih5GIPX0A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: AM9ssuSiZjyLems6GGP-okfkL4YlMCQn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX2W7Hlv99LZG1
 zLSrB3HV5gfwpXn448q86ldaZQ2cVSxEX6OKy0gfSh3Az0BfmkZCcLI+Daa2Qw6IiUCqK9Aa7Yz
 DsDxru2xapkZpx6iIDPH/Nk7i8fR+5dCrP1BLShTE3Hn9AStJwtilnk2nJWhUDmFZqOGXFDkqRR
 tLdwiiw0xOIU+ROwzsJ8BQgG4Wk233h9zVwpidBln0uYC06uBmjSniIglD+pCx1gKIJYHicatjJ
 TaVvoxEgZFxbFj1fKwzhDbb2QcUwXbwqN0xckozWB9z1jatKf01iuMntI+HDTn70XwYrzOMs+lw
 rnMfkTP7411vxYlpno1aTmJ1GiftHTX0BBloFC+VU7NRnuW7qi1aNv0WOYs8JZW6iwKAPY6kmZK
 u2ULk1pDEAD6rN5dptT/eA6gLl/4S9WCCdmPkN4mCOUNd6C/MsmYCa4y4z3DvAqkyChx24ZiDJR
 ffi0BvS7T1l/Q7CFIhw==
X-Proofpoint-ORIG-GUID: AM9ssuSiZjyLems6GGP-okfkL4YlMCQn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfXwkRrFPT179Rf
 sTw/IV5NLbVQH6UynCXounfObbX8Mb6S5fp88ulqksag3f2B9NBDcQYSUmDmal21vxCKbKGgqWT
 cifu53EusUPq26aLcYL4a5RKZH6i3bg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/19/26 12:19 PM, Dmitry Baryshkov wrote:
> On Sat, Dec 19, 2026 at 11:52:18AM +0100, Konrad Dybcio wrote:
>> On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
>>> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>>>
>>> Drivers can read the SoC ID from SMEM, but not its version, even though
>>> some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1
>>
>> I believe 3.0 is pre-relase and we can drop this
> 
> I didn't really care about v1/v2, but I don't remember if v3.0 was
> something used in wild or not.

I'm fairly sure it wasn't. Run through your devices and I'll run
through mine next week (or after Christmas?)

Konrad
