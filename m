Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506039;
	b=fsPljA32ht6K4Jcy4p85NiSIPnWl9U8oO0ckDMHO1Do0cnVn/aSIG6e/v2BIzGYuBm2t
	 rs/qNWYDyx5zx74YD1atw/7C/Pbwc0ij+4/04SpoimwJQIbTwWzadnoLW9gkMRLKT+yge
	 mZ4hQ0nhxTsvgFPak6xBu2IbZ8JrGmxEur1i1t3NRmWH6ck7FfaNTROk7akHCGue4Tcv7
	 ey/T+OVGZnhUbBvSyYBhGo6DSJlpnr/Bqz4LfFgREZEPNrevCP6OYHtMH+uWzCvv6buEh
	 hSL/aI/opO7KctGES+FCvc5ra5uQTmTckwR9LiTlk6GZPtUXPkIRsXtl/c0GLymGxsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506039;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0Qh1nkvi/8wy2+dmXn3Mz8Q/+of1KuCkkA9+L4zToXg=;
	b=S+Mi5qOl16URewaB4falBxl2cPGqRZ3lbpCcPkuwsH6Fb9FHwSyQ+Iqn6Willg9I7DxP
	 WJ+LDPUd865q8Cui/JAWSsMPd/jdMxFSRJA2Rw1WDzDS5JBC3IZldpBWiQCQy7FwJWrrY
	 eQ6gcBJxfxX76d2vvZNQzr+vfoN4yD/E3zgLJxKkAyjmluSPh+TIKJvmxYE1z8fe1l9b4
	 mWoxVSCxmbRg2qSTweCXxx08fXq0OMEknhdP7lANxwEI+rJZz7VyXTnyL+k7tBJAyXGLt
	 zv2l6UIpAzeQg3NXAY6PRKtiEIiHB2Z/c02xj58DREZiUs3U2nB7KJPZYF2Kpc80OoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=djk3nqOZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CCLQrDo8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4746E606A33B
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4746E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=djk3nqOZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CCLQrDo8
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBBBHR3426756
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:13:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0Qh1nkvi/8wy2+dmXn3Mz8Q/+of1KuCkkA9+L4zToXg=; b=djk3nqOZ18KC6c/S
	v2s4chlUS5x/QfpgKujeGhou3HypqlJVhhaqYZDWjmr8XRe2MvValO6ahxBNFFMx
	afDoNge5Jr82C2vD9IynFYZPyHFb7vw7M0XPlDZSYJ+XGhwkVPU/snY0A3eLRX56
	a6kirK/hE7Gs1D+nch2jlSNvto3XYa7Qet2P020VlI8KqgREnG/a8bA+4BwSgBWP
	qTvHU6eax37LHUJ3XdWQLcnUwNyIOWKM2uGSCFMpvyGDsASmaKnnQe8MJvFgOA2c
	C4+Vf+S9YWGLnLhF6rQcpVt+G5fknsm2DlyrtaN08LUUlexXC0hbPJAsGuiG6HKC
	6NSaDw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hghtk2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:13:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94ca150e6f0so18999285a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797506037; x=1798110837; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Qh1nkvi/8wy2+dmXn3Mz8Q/+of1KuCkkA9+L4zToXg=;
        b=CCLQrDo8DUUjS1LnDtAKfrqOYL/bDE6DPUm2F7ieeRyWTBD34rRbEmHwTRyT0Ezlhw
         VG86IW9LYaxH80ZfjND1xDtMKKBFGee4f+Zx8ba9m9RnVu8ttT7KRBqu2VLFheaRurPV
         74OMqF7UTPTJsU19F9od5AjIQ0ZWvvvtbZjUB0Y8613cyr2Cjigz+m4DUHKr3qhJ4pIQ
         yk+MUrDQ0LVl+mx7aQVTMaqBfiU2TAVzU53yYDShCYxx3a3ZpQd0zV3w/hVxyUws90AS
         5aIR6UxqYmg2qWjQQ8jBKFqflcxBLGaJ2O+Ut+1qFt5PgkOyU2zvkfKAqffkWBnv3+hM
         qQTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506037; x=1798110837;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Qh1nkvi/8wy2+dmXn3Mz8Q/+of1KuCkkA9+L4zToXg=;
        b=ZJSlaoDc0WgqROYqFoQFlhllMbUwUOEDKlvHOuQLn5gerX0xIBRPceQ1fRMvjUCBjd
         j0/8ZnxrZ7pBQGggW03fgmXympwPffi9eAUdZluWxY9djxhkU1H+rjmEOpm/Ursq3EFR
         XpIvCEpg977DywUtqlbz/S0iVvZwIgug9h0n5M/D3Qp1ttzosyZ2mI39yFHgoB+/VDlM
         HbWGVC+/UJgRbd8vfNKRwSwA38hNywUTzwwjKditwjHeN2NOVYYeVeEQTlhO5jCJyK1q
         6ZjAbwuKReKszBJAltqQORbtinO9IH0UV7bbdcebJR3bIJLnYzfhNMF4ii4+MfsaaHSr
         pMzA==
X-Gm-Message-State: AB4q+uHTPmBkWbDzfc4wd5bYUmB9QwnBxJn6wm4BKuuSCp4olNJ+HrcT
	dbq0Ag8uTzk6gZIJENUYkmUAq7S98d6i6fuwISzSQB63ZghbwXfkVNHnbBhSW2f3AjOMXzkPe9N
	IdWRBE4aqdRNwVOJFJ6dgv0IgIpi6WzXs22X5PXoN+f/c3MHIDOzuym9xPTMrMmSQxHCQ
X-Gm-Gg: AZFdTZd4Q+D513dkfLXDnY6fYe4W+FcJKnBf7qdUKIssrsL2/HZE6C14VVYA5f1oUZd
	op2Crbpw71pO7LCDG5zazdjJmsrhx/PatITdMdex714vDXoWLGyZU5cKfTiPjtFkj9OBS0tfGmR
	m9XERWybxJV9PG/YLX8TcCmCTC4UqaS3vYY6VbcY16f1LlG1TeLlO0OuziDb8I+3X1n8d0snKGR
	9S834Q4uVP1kqc7F0I0ON3AUebyBaE7kWGPdTIvBLYezAUkULtjg2JE+opv8009AxgepvA0uBUh
	ItUjjTuZXvXHXrxT4Vaud3KmTnbUTQFbApgatWvoOBA7Vwber3B21o7o2NPlkK/lbkwOQeCY4ee
	T9HfjcqShG5AI1DRUENrI12J1SG7Nz8tSKWFKQ1n9L85nrM+L3VlyvaZ5P7JK/OBSMD+9XbEaRQ
	muJngF2A==
X-Received: by 2002:a05:620a:4894:b0:94e:49e3:cc15 with SMTP id af79cd13be357-94f0f9eb959mr260514085a.2.1797506037278;
        Thu, 17 Dec 2026 03:13:57 -0800 (PST)
X-Received: by 2002:a05:620a:4894:b0:94e:49e3:cc15 with SMTP id af79cd13be357-94f0f9eb959mr260506185a.2.1797506036767;
        Thu, 17 Dec 2026 03:13:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8c37sm2757644a12.33.2026.12.17.03.13.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:13:55 -0800 (PST)
Message-ID: <cc795db5-76b7-47b7-a2fb-f361c78b5eb5@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:13:53 +0100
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
Subject: Re: [PATCH v2 3/5] arm64: dts: qcom: nord: Add GPU and GMU nodes
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Shivam Rawat <shivrawa@qti.qualcomm.com>
References: <20261118-nord-gpu1-v2-0-8d6d9908b7c5@oss.qualcomm.com>
 <20261118-nord-gpu1-v2-3-8d6d9908b7c5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118-nord-gpu1-v2-3-8d6d9908b7c5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: -XIlEh32uvGgaHLHC-OzrLVaqnxTZMKo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NCBTYWx0ZWRfX5/i6xpkGkLfp
 C5TEc7AAIOcjzhQwzoJy69WTkSc09T8eqIVRaigP9VixxRehof98T0IveZd/PXIuNCm8Xhho1we
 LdF/SqJYFpd8YLd7LFtNWhnicODgRtv7JLbhlF53afSZ9dELP/+6UwQtl94Qx3yf1WaNJYXgeNB
 xzmZBViG1sgmlzoXt8L7FLnZAc+yNMKbkQAUz1rB6PRZ1m+/I1I7UkZDqHtfhgbd8cMvDTH6VcH
 0oqKhk3NwahavFopXtyhv6y4ihmXOZCgJlC4Dvn91jGGjxwwqE5C2rc/AStWER3KunuFmDElYeP
 J2YsjPIwK7eHxAazqSJ0nHwIt+KLCdV7HgWQ/CZfWGSU9tPWT8ftdmknPuP/orCyr59r8E7qejQ
 OyJ+aohgmbC0VNnnS3MMPx4V/u2Nt1eMCa4i1d33vI4hhRYYOEcMZk98IlM26yz1OlKarOyqNa+
 zEUa328CrzgFLpiZUVg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NCBTYWx0ZWRfX+uQUM5ynEy80
 SieWFYiVDa2uioskZHPFhff5bHviv2CUILlUMtrPksiwU4cIMjCSVkUaMuw3lgsXjvmR5k4NFKQ
 DQiM6e+V8qoF9IRqzXP5OfIvGXhSYcw=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23c3f6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=GS9hGxBgXBVpQNT4ZgUA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: -XIlEh32uvGgaHLHC-OzrLVaqnxTZMKo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170044

On 11/18/26 12:00 AM, Akhil P Oommen wrote:
> From: Shivam Rawat <shivrawa@qti.qualcomm.com>
> 
> Nord SoC integrates an Adreno 753 GPU as its primary GPU, belonging to
> the A7xx Gen3 family, along with its Graphics Management Unit (GMU).
> 
> Add the GPU and GMU nodes together with their OPP tables. The GPU sits
> behind adreno_smmu_0 and uses the gen71300 zap shader, while the GMU is
> clocked and powered from GPUCC.

[...]


> +&gpu_0 {
> +	operating-points-v2 = <&gpu_opp_table_0>;
> +
> +	interconnects = <&hscnoc MASTER_GFX3D QCOM_ICC_TAG_ALWAYS
> +			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
> +	interconnect-names = "gfx-mem";
> +
> +	gpu_opp_table_0: opp-table {
> +		compatible = "operating-points-v2-adreno",
> +			     "operating-points-v2";
> +
> +		opp-468000000 {
> +			opp-hz = /bits/ 64 <468000000>;
> +			opp-level = <RPMH_REGULATOR_LEVEL_SVS>;
> +			opp-peak-kBps = <781250>;
> +		};

No speedbins?

Konrad
