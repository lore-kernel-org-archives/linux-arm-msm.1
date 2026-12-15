Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336080;
	b=QgWmiXLI8I11gfweJoZW04AuHZIrKAl5XcOmZG+fUI/TXkfr4qbL00oV1vi/yGVty9MQ
	 ncSQORA2A9DeojGuLatEf8jKEL9Fnzk8qzqUgY3qmw9ezqncZWMMlvo/uO896RusiNSYe
	 0NQRLLpXNb0JZAjppJRVg1cTY/a3VRbAy0qz7UEmB+OPGeIrwV0CHLXH5nfda8nsp4FUN
	 9u73RJFWom7n+ncDDwBUoTog08xa5Ly/Rj4x6goBXYyxOcSEwmLZg1DiAvcLkVGaYET+j
	 sQ1mKAYtF1HgceP+v/M5bZLT9BGg1nFxKvgqH0YF5T5PheJut/+750rYvm+y64GNumg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336080;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cOGWVqHkB7CZlNBv+PsjDcZB1oCCoK4kEWLrvSNZkew=;
	b=K/nlHnC4WakFM0rDlJElfBRXqJb6juKfTQJ176SecXVH2ROgLsB2/P0AkUS927DP/bwR
	 /odbxz8t/jKkQxe80nrDGwI/88UAr5Y695r7owwcn1aMLoFuSP2a2NgPkWkV/5OHJX98y
	 zCXjtL1IA4IfMrt2WFAtIQUcOh/4bqeQDTuhfi9GQ55gC56ihEwjCVDqg9m6uA+t4eHAD
	 lvyXptnNYFm1R6yJ44DYTVUHalEITpKTawllQn2jbE30hkgc7FkEZ+bCcFpdG1INLQdWI
	 HgI+1M2LDLf+jFVO01RafKZMWSb4RUa5janUEp2r/TUXgcxAulYPYCdnffkdAJ3TshQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gSBMbBNd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="YvqV/uXy";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A54606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gSBMbBNd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YvqV/uXy
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF96Cdg2763029
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:01:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cOGWVqHkB7CZlNBv+PsjDcZB1oCCoK4kEWLrvSNZkew=; b=gSBMbBNdDyZEOgyP
	KI8Gpz7vM2ySt8+0xH22/sCw4NgjE5DMVmB0Zi3Z8pAvzVwwvqhtZkBU1gTvBp7t
	uq5utyb2ifIRO1JtHfo/WXmEi/u0BHQD8I/VK6Iyk1FvRR1yYzjMCRnYSB54OibE
	nJI/5Ni4P0j6e8n6uFPGxM7vCPa1cyGjVlxTWxV+TL14gswrHA3ayavbTJP8+G+k
	05ia6VYuoq9FWKiHBpW3eLxORTv5qRO7GoTxxDN+RTWXObzmPU08jobaSQEqHa+7
	yWN0Mb3IpUiOfq5I1c6V664L9Idl39aLP5HRaRtbP2uXv/HULpZ/WWroELStOIK7
	Bzaqcg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sb89j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:01:18 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so15825e0c.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336078; x=1797940878; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cOGWVqHkB7CZlNBv+PsjDcZB1oCCoK4kEWLrvSNZkew=;
        b=YvqV/uXyNz1BtY4wD7sR/LfanLTvvV1xhYEsYs7CMgeTwsgAoeKFKbcZ+D2RTTbLJY
         ziEh17nrvmzmwPbSqUkMODyVOA1hPd/a9QA95Vh2noQrQz0kdt8IBmm4Hpfe6ydm711Q
         IRafKXVxOH/0tfmUGhRQQz7AFl1woX48t1myaKICj464mKyeOi/jMEzAOYARXQsZnedv
         tlNO5uGwMrPGWze8ktp8IeOmhp8FtEHRHmU41KBV/WA8r5m2qyYcrYTmvpUZEpGQ0r20
         XJpk3wxZqQ7ApDCZyIuRmoKhCaCT3ihkP6DUmXnwSWywu03OBbXxSdWXmzN/aqblax72
         YWFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336078; x=1797940878;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cOGWVqHkB7CZlNBv+PsjDcZB1oCCoK4kEWLrvSNZkew=;
        b=suufIOJTNRY51Qkh1TWRQvNdXtfEUNAolw3GaZlLnAvzwt0xoEbqfWrI+INpm6Ndu9
         n8BusxMgRkh7NZvKVciAa1I7t+NBlyApj0sZLvtzNB5cEcmxW0rnxvnrcyax1sz2ugkn
         wXXaRR3B3awlQzyYz4YFrp3oUX6pXxPMtRNrxOTdGpkF45OjsaI8BdRgp8tj/CrL+g2b
         wGurlocZtBl6YgCwl2p8bFPQ0GWvzWtRhhSD/MN2WbATuPiDcwuwDZiwLFG+/ENUyS7i
         7xEooR3Q0J6WGam2kZilMe1CAs+pvq0Pu+VXPvecpE3NRUrMF6H/VI0gu94afkzDkgAB
         1Nvw==
X-Forwarded-Encrypted: i=1; AL+hErGi6pxj7p8fgoRq6qwtcOO71r5NlKoa+yXQrq1+VVHlFlCBrd7WKiQH5R+ucokSlcFCDXykoPj613CwLOiB@vger.kernel.org
X-Gm-Message-State: AB4q+uEz9VvYSwFHwJIpwr2WkNOyS+9a0Y5slbR4YIe3MH7ISaLJ6BWP
	pcOitLvafuHdx3dKZbXTX1ONUjClpYbGXOWODmiH1tChuiCJ2rnENAFUCK8rzUnuyJrXu1KBuyB
	OaV4KOjYKs2lH8qdCT+fWskO99xEUXlu4ftSy6lIt0bAentLWjHsA9YUxhPPuf0exPx2e
X-Gm-Gg: AZFdTZcDj3E1j97Vyltg6/FjLEAyUJ1HKDVyDiS5KY9YqYUdFqKRN83Co9pLxVrQvgY
	uKbbFUsj0twfP0vEvNHyG+gLUIrnFFUmFd6nXplZoqgIo2mMdZi8KTzGJ8NPeTGF7UKHZMWCO6g
	EJQ3pWBlydMXW/020Hn6sI5ch34qWqu2+U/UBYhC6TpaGS4dm3xqnB+DGibDZAmsFG4vbpK43TQ
	m2vm5GmIO1FLORr94AWj5IyCSnTnBgumKvLUi+1woMlOZIIxo/uoKvjqv+MM5+uOtl92ihqxdGP
	dkYKXq9inKqIqYL3NjwPLQ8g6GHp1MxupcO9njVJr2X8+CESnpS84rYYHuuRLKw6w9fqXekxHSl
	43GxZ1PWzRulK5VZAOE99j336j5IcFYE4xd4E/SOIOPfJ7HsBm4xFPWJA/4mxvoT6YtyoC1w=
X-Received: by 2002:a05:6122:1061:b0:5f0:4e68:ece2 with SMTP id 71dfb90a1353d-5f06c798433mr6260144e0c.3.1797336077703;
        Tue, 15 Dec 2026 04:01:17 -0800 (PST)
X-Received: by 2002:a05:6122:1061:b0:5f0:4e68:ece2 with SMTP id 71dfb90a1353d-5f06c798433mr6260107e0c.3.1797336076961;
        Tue, 15 Dec 2026 04:01:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578919fasm51735666b.51.2026.12.15.04.01.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:01:15 -0800 (PST)
Message-ID: <3db96831-745a-4159-964a-026c4b7fd97e@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:01:12 +0100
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
Subject: Re: [PATCH 1/2] pinctrl: qcom: lpass-lpi: Restore pin configuration
 after LPASS power collapse
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Linus Walleij
 <linusw@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
 <20261214131721.52837-2-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214131721.52837-2-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfXzTwEm1HKGofv
 GqpivgndBd4VNCPNYUHm2v/hYGBxocSYwg1FXJ0O2uj4kkHQ5OW+cNe3TpLrT8GgqqJ4LzbiHzA
 xRt7QFo4s6gD/VPrk93yc0bw9/fluks=
X-Proofpoint-GUID: my-zPEQaVKo46LZt5aKp4dD0hpFpG2E1
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b212c0e cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=Oip5T-LCDctqVLc9nEwA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: my-zPEQaVKo46LZt5aKp4dD0hpFpG2E1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX2ZfRSJTxGaO3
 cQW4fAO8CQHxsPbDPUWhzQeM7BDZWSYRgWWpbn5ol5E8IP3TRypmKDnQapPmPy56sX6gFUuE/oo
 VZ+Cg8qQiJoVtEfr8DgrCcTpU8Votzh7x38BiAtnYWAEhha/8YgaiKIan8CRLE3OVzCMUKifkMh
 U5hJ8Uw/Z8tEfCIgu+TeNGuj7GYyEFZ7IYQlbNPrfAVzKcmISA0QJWJey44xuiTuuhOsh5BA+A+
 MNLMQLtfGbcCq3DrwzFV/vJ4qcMPTKZBKAVlXL3g2LLwbTduYg7OWGE4kOsHLAY3rD30CoE4pmQ
 fpwvdKoRCbBv6YPuOrG1eFMkBCwClAU6dcQnlzffGmLIdY4s0Lh7zi69+Wt5KJN5cvtuaTp8lj/
 Xg1QIKaSfekJiITUBUrm702p4EaVFqAOUIKm/3sVhMaK3CiZ/s4W1Hy3RwCVACMxN6xc103ooQa
 1qmsqoH048EdtFjBiXA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150047

On 12/14/26 2:17 PM, Shawn Guo wrote:
> The LPASS LPI pin controller loses its register contents when the LPASS
> is power collapsed, which happens when the ADSP restarts while the audio
> blocks are idle. The driver never programs the pins again, so after an
> ADSP restart every pin is left in its reset state: an input with a pull
> down, muxed to function 0. On the Lenovo Yoga Slim 7x, this disconnects
> the clock and data pins of both speaker SoundWire buses and drives the
> SD_N lines of the four WSA884x amplifiers low. The amplifiers never
> attach again and playback stays silent.
> 
> Keep a copy of the values written to the pin configuration, pin value
> and slew rate registers. On runtime resume, compare the configuration
> registers of the programmed pins with the copy and, if they no longer
> match, write all saved values back. Write the value registers before
> the configuration registers, as lpi_config_set() does, so that outputs
> don't glitch.
> 
> The consumers of the pin controller resume it through their device
> links before they resume themselves, so the pins are restored before
> the SoundWire controllers restart their links. Pins are not restored if
> the LPASS is power collapsed while the pin controller is runtime active.
> 
> Initialize the lock before enabling runtime PM, since the resume
> callback now takes it.
> 
> Tested on the Lenovo Yoga Slim 7x by stopping and starting the ADSP
> through the remoteproc sysfs interface while audio was idle.
> 
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

[...]

> +static bool lpi_pinctrl_lost_context(struct lpi_pinctrl *pctrl)
> +{
> +	unsigned int pin;
> +	u32 val;
> +
> +	for_each_set_bit(pin, pctrl->cfg_valid, pctrl->data->npins) {
> +		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_CFG_REG, &val);
> +		if ((val ^ pctrl->cfg_shadow[pin]) & LPI_GPIO_CFG_MASK)
> +			return true;
> +	}

Hmm, this is a bit of a nuclear option.. But I suppose it should only
take a couple dozen ns..

Konrad
