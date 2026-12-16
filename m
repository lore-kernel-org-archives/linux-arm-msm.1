Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436456;
	b=03o7R70+ObX92+9XLYcAlA/ZQgeT2wema0SuetVVVHEH2CFxdAxSdBisIzlZp/XbK7wn
	 kpVrz5HT9gC4UM69YBThAyOZsd/yY4KW3riS8qBVE0geuoMjizosBu28/BtfOWJshqLzS
	 6fFwQ9UaSi77LF+NRzWXwKgdHJpApC8rF7tayzDw+xB1zsGkz2kvktgUm2w5JYZy0h+O3
	 pSV0PcK2eWEMZvB1PTQ/DWwBN/GX6sb+ftJvTadlNF71m8htqdEXs+sABNjnVX06YkP8l
	 RkP+5aYwkEgZQ/OIi35jgIVG/rWnv/dmi8GhHI1jeZumPU70bBdyl9x3NrQk3iYiVUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436456;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Te4YmnQsOIgjIytoMZ2MUHZfaWWCFa2mcBIeAPGIrPI=;
	b=xmEQ+bo7cyOTgV8WQqDV5kWB8kEkilYOYXL5Hauu12c8KM1uAu69Jv7QtqlGmidXdcEI
	 UL1bXYvOSXbTXa0MRFpfKQHeMdPEeWbVmyLp2zmaVkMQEmLkQ729EAbb+JgKI3tsARNA/
	 5oOjfXKkYOkzPgJFgIuARkGrAvCUyT2o+97NDeudC9PucmcztP5aSm5gjeD0l1DkwQGSX
	 cCP+XYN7Xxc4lUuqXO/gdb/aYTln190OyfhGdqboNouhzMOpbHPIWEOMG4Uq7iTgZq1kZ
	 g6uWJ3COd5GGjZ+D3aWqX3B8hoPOkasZj0hOfxlnSP5UZj6gGMv66otvGqFssvcM/fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QolMJ8t1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvYznmJx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D154606A327
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D154606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QolMJ8t1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvYznmJx
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpFFS2019242
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:54:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Te4YmnQsOIgjIytoMZ2MUHZfaWWCFa2mcBIeAPGIrPI=; b=QolMJ8t1nCDJ3Dm9
	HPrmL0E68jxsf2cH3DruZev8eU4bBhprIYP7K92ihpiV/m1cAlMhXv920IqXQlVo
	M9zgtl8S7RWAAOR9JvJnWjvjcKiH4EAGjwXsIbeiJxLEsjGfCeKK1xJDlj1Y8wPD
	AxzCBOjMFkS12Scrm4MXKUa0cuhyqnYUm9SRDrJ1wxkACRChwqFqwefaJBj9DYUD
	6D9atsd+y2h9eLEUO/euQu/ktykCisfX/PmRBTF4ONVyggO1wwH+u3ozZEwXP1Wr
	KfIScXJvshld8a9QucwiGTSNixixQHbiniQq37E9w/lWL/AgLokhxaukrOndm8Pq
	NGaf8g==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse715ae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:54:14 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a17e55fb16so32644241.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797436454; x=1798041254; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Te4YmnQsOIgjIytoMZ2MUHZfaWWCFa2mcBIeAPGIrPI=;
        b=KvYznmJxs051OfqF0Lwq1eT1n/NWny3Af7rcsBfNlFtfoQjtx9lQypdI5XN2nanuv2
         vfgMgkzG0xdVJYmPiWfY0dEPakvYk/K/O9H1bhFOvooSxy4UBOVX+FD5wDyj9rzgUrQE
         T086oJ7gbMMuHpSdyVRkOFUtdGMB30SjTKFQ4Cz9KRMzPgW4gwPUXI3NQA06H0LSDSib
         WyHqdsxJuPwjheiHpf80a2S2STGv/n+L/NWq6Wzf5rXFj0lXYUjheYW9XQ4Lusshixu1
         PceHeqtYv7F63M7p1GRYWmz5kyyYT+1hbvv2iuo4LfmykGo1ymN+hWGQFhqE2PHAE7/a
         xN9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436454; x=1798041254;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Te4YmnQsOIgjIytoMZ2MUHZfaWWCFa2mcBIeAPGIrPI=;
        b=OcGba3VPezig2b2e5iLmHM6hBy2rqp3OfKHvUee8AkqObmMWktPsLRAWutYIhbFEr9
         MaPwM4hn6AOnbOilxhG9noSVhUXoQ5L895ayKUyJLtr4/9VLnoEvEFXorSJlYWthMYoj
         sR6P86ZalwEEfkI2IsEpyfCaRtKlZAzC6iZWDqo2cGqPH1H7BWOQwGAkibE7B8zOzgEW
         GbwS1kOnAXz1l34Q7xq8citZOjE6smGxKLHUzYY677P5GavURWq7r+wzvKLqRrn0/FZA
         aiHuKLank/5IHtid2YUX5KTXo9rpKfgCPdVLkZpt7aJGN4A7ZZ7kpOM8hdbYEiPqbUh/
         jJjg==
X-Forwarded-Encrypted: i=1; AL+hErEy99P1IQf3EJCIXYOz7xmCQq+i+jJW1IvQKY97Zv2rlU+ZHfd0rYx8KbcEyUj6ZRyHkTUoIjm74QtRj0ZQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEV3F+t3vGddgrDP4x2SPVU4vwr05uBRnA5iDI4GybJ0hFYNzY2
	bWp9uDfwajwZtvySTuHFaNPLyt18KQoKGtoFvP3FIbD4XiiXOJNnCNOohWFVIoicqBLXocdVz6M
	O5DnBa2EBPvrN0jEJt+0QJJaZshwrjTnt63Kq7/qCMB32haCgBI+NjRLiVAiHIhAnoFFt
X-Gm-Gg: AZFdTZcRuWrIMwrqXxRyAV4+IxoOpurCWH/jV9Y5HlhJ0HoZ3DVw/MoAd/jI/wWgxlD
	Y0DuhPCTmGOSadhqu+kFmMCWD+LAo9VvwF/B5T3y2na5xkAvGAcb61hj1Y9WUzBFy6MpoO79Ysl
	tMIvLPT7uRiAgtNCkdb6T43kCyxxZZyAF+bivcMZ8qLVhTxQikw9uNSmRDDla9HNV6PKd6MwwG6
	7jRMGiEZBPMQY418Gg2xp8BaeyofI3oCYZ9cB3aUagkR4VSBoW3YzEJehwBK209/K6kmSjloR8D
	w8p+WjZTuvKHGl4fVYjuo+5AutL0ss+6zZgcIXIfhTYHFJhDvzFWh0pNhLrZU6iYTVb+3BVFgI9
	lwotIcixIzLkfAiKFPU0TyCNgVtTRQi4tkTqi6bjsB3QdjWhLHICOkLnZ6BpcI8rZj8kUdR4Ii1
	GhAv9vyw==
X-Received: by 2002:a05:6102:8544:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7dbd01f2046mr1432727137.3.1797436454258;
        Wed, 16 Dec 2026 07:54:14 -0800 (PST)
X-Received: by 2002:a05:6102:8544:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7dbd01f2046mr1432716137.3.1797436453696;
        Wed, 16 Dec 2026 07:54:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805651f22sm2038310a12.8.2026.12.16.07.54.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:54:12 -0800 (PST)
Message-ID: <8457878d-c714-467d-9dc8-5874f2161fcf@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:54:10 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sc8180x: add Iris video codec node
To: robertijtsma@gmail.com, Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207-qcom-iris-sc8180x-v1-0-cea59ec42c95@gmail.com>
 <20261207-qcom-iris-sc8180x-v1-3-cea59ec42c95@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-qcom-iris-sc8180x-v1-3-cea59ec42c95@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX5JQSLOBTICO0
 ZduT5E3Gq4qgTZE0gP2IjL7Cn8p0splqncpv9FlGfpDo8PyL0NZrQpY89cp7mx/Bl4HrAEQTdnY
 /vAormxoVdgHPLQly5pt73mRe5tZnuk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX7VmhhfhfMF4L
 Gcm1l2F3ogef0AtMRmVu6zz7uxrCXKAhFk/OYp1Ja9yUza5qyZxwZDs/Z17WAhkZNrv5+tSiCfn
 PkrlYFOKVQCeZ4a3U8cnTIL7GETcFjJysFJwq9pP4h9wRVOA6ypSQC+f38VGMfiriFY4V4gJwEM
 +mv3QlnGIr31rxZY0Az8u8RgpISP96Q4WfK1GNNCfdIrA0CQxnMbAt4A+DJFwMeJivUwBGs7OZB
 7w3tKjhUrPkWvXUg9HxtrzErom8SFljDnJ6omo5PRjuKzB8oFsPFx4snV7XDiPj5zN5Q9yPou0h
 g1w4J13cyKcMNVxjZH8qOdsCqm16yCmhcXxrxy2klz3lYF5+2xA+hxx7BDfrt7kHII3HmIb/Tb8
 ze3ot7UDU+GVcToexGJNXTv9yG2xf8Jqaq5mMPifbyPumV67tbXdb5N/SPGLFYrqS6u5KVsi+tc
 LLbMuxnxqu1CLZx72Tw==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b22b426 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=3D_ubbPd19lvo0P7JR4A:9
 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: w9ejQVN3XAX5k8W5pkidXVC6_92igflt
X-Proofpoint-GUID: w9ejQVN3XAX5k8W5pkidXVC6_92igflt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160063

On 12/7/26 7:58 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the Iris 1 (VPU 1.0) video encode/decode accelerator node at
> 0x0aa00000 on SC8180X, wired to videocc, gcc, rpmhpd (MX and MMCX OPP
> table spanning 200..533 MHz), interconnects, and apps_smmu (SIDs 0x2300
> and 0x2340).
> 
> Leave the node disabled by default so board device trees can supply
> their board-specific PIL memory-region and signed firmware-name.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

Because of some hardware.. specifics.. you'll need to incorporate
the following:

https://lore.kernel.org/linux-arm-msm/20261120-vpu_iommu_iova_handling-v7-0-25a771235a7f@oss.qualcomm.com/

but unfortunately this also means we can't take this patch before
and its dependencies land

Konrad
