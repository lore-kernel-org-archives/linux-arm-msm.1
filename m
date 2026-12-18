Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588276;
	b=zc2PTKCapMzZyhKkEI3SVk2P7PQr0ZHIyZY2TzGsV++bSnJA7YhEqGdGEWwKLBKveQjT
	 Kgv8azF1Mi/rjMOc62tDN/l6lpTjpPj6XF7tMWs11Rrqc+V7urf3XrbRlcR8CW5quDa+o
	 su34AhGqYDKFhKDASoRlAYZXjNxAyN5eElLJwaoEPU06VaF0K75NlCIvyV0OEtDPSMvRZ
	 cBwvENBAwDtI7oc2FEeV+pwjDHwX2GH7xUMtwqizXVBabEScIo9VyNbsAD1WJ+59DKwYS
	 SooNRvIrSoGJqJpouNAczOaoiWeg6MHC8DYK+N++woYUynCa/qXt7jM8rxXwe20F5pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3LF5LcW1J2WM8tuC+XTTGGEu6lKbapLaFzbw0gD8VwA=;
	b=F9EOeGePMae/NELS6CRHWA9hk/ORjzCzgXxcwD1KVb4CezQvngIyEH3rYchCWp3vkzNR
	 JSCSawBoYbVSkd/7t563Shhw9HoqFf9UmFKhONmRxLpUEcHavvmJemSymcfv54uP8c1v1
	 weIGeLN7JNB/b5TaDmLpOH9ZjYvrFjXnR8PrSUEA6ZT/EKSQF40DNkoan/j6K0MPszTFT
	 MEhaWhvycU4SDUmq82cjMijyEQkzCmTFPEPMWfpwaTYZxrTLMjIvQmUluwS8W3VByGPlP
	 DNAOQv6k194SlekzMg7jkG6OaqkfpaRcBkVaRB2n1VEmRcwjpYgy+uxCSIDH/UpPkTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kVzlS0d5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FL13hobK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0200C606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0200C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kVzlS0d5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FL13hobK
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QFu03126819
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:04:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3LF5LcW1J2WM8tuC+XTTGGEu6lKbapLaFzbw0gD8VwA=; b=kVzlS0d5xpkHeZ/R
	iwTbLTcc+aQtopR8P5RgNVjTUW9edBPpsBHy9ulxq0+0hQ8N7RBZQXsygA49LJHi
	ePbnqqDOtks1ESOKLzTIcNES9Mz7B7FMwuVfoXa02KbqZVFWeltTjB+h8Hv35x1x
	DL97JZrF82qwLKUmSSBpsHLSc6EyRxVlOus58m6+gc2onQdo/9M3m/z7Q+IvVv2g
	CGSgVQ6GNSUj3agrzdJ0yJssPThREKrbphSSVU/LunW/b1R1EBJClcdNXMIEyzhV
	5gV5KbQo6XCiPft33O4R+XFvOpliru9mk0sty1OPlheYaR6PcTnC3WaIcJoUbBKK
	h7CJOQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8v9y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:04:35 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5360b8cf8f5so4138271cf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588274; x=1798193074; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3LF5LcW1J2WM8tuC+XTTGGEu6lKbapLaFzbw0gD8VwA=;
        b=FL13hobKiP6GAmoLuhaKYp9Q4YuaZWR9dZTpHFeb+pZ6w98aUr0zUAUYVkVQcNnWx6
         2hBMULlBAQ/jeGH8yeRt8VSQxBI9dpmJSWCPRlV966N67KsZPgHiWWY6zuXQAJnF/S0a
         vUHp1oG6mAUxLGz6OweOZL1ibp4p67YSgIGVGBt7Wni0q6Ki0JCfazbWVKfM1EczYTur
         trgzUnI3dLPDunfDZuMD3oiROYwGBGDN9z6IzaRvXlCZJpCImw31dbUd1MjzfSZs+8WU
         cP/iFw3Izfy0J6n/k1YSAFAQjMx/Db9X5dGBpLccUdCTQzUijkwDT622W4Gl77NRBYQA
         kEPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588274; x=1798193074;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3LF5LcW1J2WM8tuC+XTTGGEu6lKbapLaFzbw0gD8VwA=;
        b=JpFHQz+1JIvEeeIRCJkkKKJR9jSh69ZURFEz8A8+YHn2r/4dW0dPVxNWUU+IaWJTtR
         TuABrbbwQO2cnoU/142XZBWYcqhu3V8k2tYbWb6EQuc0jfRUXnuQDGhBIO6xjYrESPdn
         ZkUo1Woy1IBSnnr/iMGldXpjIP8f72T0tTBMrWc1LkndVIUIu1uXfFKAZZMI38ZV9Wmw
         MLUdC1bD7KUw0spx8rZeiGwqApM2fOTQC0AMAwA+4UFKhrac2SC3FXxhhQWN32t0c0oP
         opHEvJdUNRDF0MP8hJXI8bsQfvbkn9o2ae+MvS4DwtoYPDD8mHBXxQfOU+H/xuva+N3h
         lhAw==
X-Forwarded-Encrypted: i=1; AL+hErHdRA/hO7hTrh/1M3QuLSY1Cet8P/XboapvziJfm2vQlXYeyPH3oUNGlxzgv1ru/86bFaWdalqhfLySo5Dv@vger.kernel.org
X-Gm-Message-State: AB4q+uH3fW0/DZdso82cFCeT11SS3Qt8SMMEkbJz0dMxPRYRY4pggTV/
	eLJ9cC5XGqmKhrPLFpwDoggD7+X8qBjdwOdE4gf2uokNVT2tmR4gQDMceAXwsjRWvdHmYvgmVhB
	Ao9ryy5XUbT/oC1p+3ig8kS6R6/DPuPttRpYwIqOMoITxZKtA120wF3nmeYfxtZGRJonZ
X-Gm-Gg: AZFdTZebzESCtmTSDohFggF6h7Sb69wwVTMBIOEJXTGUNx0VZaut06uATrvYAoTK2uW
	RhdoRycy/1v6wmeeVesRzw0Kp9bHUYlAlrjlaCrN6UZp3yn9P/xa1HVZmn6r/I88GFOMT4JIutG
	UrCwv7sviuhazDdX07YplIf8pKrjoqvDKkKGZywLMLqH8XzznT7ECFFkJeMH6pAr7RLvdA0eZQG
	navkJpd8OKmsqXSZ2wHbzP7KVT0A7AkBaSEUupqgY0IFN+Oz2c3HimVMCvrP0V4VlGW6Sd37X+Q
	xeePeMIaxsEoOvR0nvFGeyw3VqW4s9YeysGTN0go+JAg8LIMmQ4nlvnUm1C6hqw5B668LJ7aKlc
	GO6M8AwZEp0t3nM2+Tmvj846AiMrwT4DqqTfdyuBxDysVa2PRHypsb6cuPh2QUYboa2PNJf35OR
	77aZ3Ytg==
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr75476811cf.2.1797588274190;
        Fri, 18 Dec 2026 02:04:34 -0800 (PST)
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr75476131cf.2.1797588273546;
        Fri, 18 Dec 2026 02:04:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56ff1c7e6dsm28274566b.76.2026.12.18.02.04.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:04:32 -0800 (PST)
Message-ID: <9371d52b-7c2b-4326-8e49-33241de258c8@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:04:29 +0100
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
Subject: Re: [PATCH v2 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX9fLcNRDRHewF
 1gXMLS54quPf3dVcByTvmS+Y08rVg2qMkNKZwznsEYC7mQjptpgiEskM96LkYvsxtHXa4ZphBKR
 AmmxflTyZq2lG1Nt0eIrRw86A8x3HfqRfPgr7xrx7Xi3N3HspLY8nmyMecm3XGhFARhnunTPZgZ
 kVtXM6eXX8Ygpwmguun6Em4RjZbohkt9SPX5/FZhAYR98IWJ9bOnKlI0rEmHTxlYrgcSQR1DJrU
 luSY7re+BgcyBWtzS1LsKLEJcpWXnx5zoMwn6OVcXhlBm1whQ4LOuDaO8OgsvnmrMUgkp8MX92m
 p7IJMbqSR/3k93nJJ+jkG/rSitmK6NzNnFhHZ3V6ppymnL8KpEtpfdIXc+Q6b6wd95tOo5lk3iO
 7dpTmRp5cA0V3PoZ9/F+mOxTCnldlG+iMhzLul7w0EgS3DJ+Hl/EW40h32ErVpvIhhJIXWrY0IJ
 Iz9pN4Ayzjrp/xaV+Tw==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b250533 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=rbNGVt9Aom05c9ncFicA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: 6O58PeAnPiGIfIho6qD30-A5RRd0hF2V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXwsz/tkmfJobj
 9TtMKqDrVSmAD4Sco4lYRMhoa1yLSkQGp6Wo3wXcGWAMC4t2ljzspKLA6jGeUzo1nQYUjzYZtXs
 onrt+7G7pxeZjnOkICM54J1PNZyExhg=
X-Proofpoint-GUID: 6O58PeAnPiGIfIho6qD30-A5RRd0hF2V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
> which runs the sensors stack. Add its remoteproc node together with the
> SMP2P, GLINK and fastrpc compute banks on streams 0x5a1-0x5a3.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

[...]

> +		remoteproc_slpi: remoteproc@5c00000 {
> +			compatible = "qcom,sc8180x-slpi-pas", "qcom,sm8150-slpi-pas";
> +			reg = <0x0 0x05c00000 0x0 0x4000>;

sz=0x4040

> +
> +			interrupts-extended = <&intc GIC_SPI 494 IRQ_TYPE_EDGE_RISING>,
> +					      <&slpi_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
> +					      <&slpi_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
> +					      <&slpi_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
> +					      <&slpi_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
> +			interrupt-names = "wdog", "fatal", "ready",
> +					  "handover", "stop-ack";

One a line would be best

[...]

> +				fastrpc {
> +					compatible = "qcom,fastrpc";
> +					qcom,glink-channels = "fastrpcglink-apps-dsp";
> +					label = "sdsp";
> +					qcom,non-secure-domain;

Do we need this? Or could the driver use some adjustments?

Konrad
