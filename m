Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416562;
	b=vUXC1u3Mhrpz/yCtmqqOHIwmPNV6wKvFZJp/E4n9YnvfpMx19AKKGHITrgXsiwWG+VZl
	 B7n7IIX8keFHnpN8GGV4ai5+24fH/mBaRRJCOIme+N8ShK+ugjJusKDi8i46z/9xJcDCE
	 M9JrdGidPXutw4IPBmWVOXNYk9xlc6l/chwVv6oNkh0RmUEg6Rrns600Vgj4XIBm18Pr/
	 mElG3x099Lk9l15Ub3+51Xdlm+t78m1ptvm1+YT65zF36IkOHsekiCAfp8Q+lwl1EOFHT
	 Fiqb6vKVZH0MHfCItAyRWhsDUyVkJT/AoS9RsO82kpJeTuIBtWNofrdIFJR6rvA7aTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=;
	b=ld8wHXkOrBVsmGgT6ZRq37aT4Diz7dr2Fcp81jTuMuzHgldipvxj1kGLUyPvqD1CNFb4
	 lJUtDjtY+gN0TaXkWu6MEL3Kg0sWVi2XjufO2upfyFwTYp+I7L6dqYaGdU3fYtvrvBV/w
	 2hJyLY1UP6QEYVR5xHDPfv99LgXEjonwJawqf+ItBtmX5JCcAo3A+dgH7bC1W4HfUCCzY
	 bOTuTzGIZ7kOjB1+yxQvsFT/0HLuSkUS+1x+eU3yboIsKSn4iq+Wtb0dGZnuegNC3vtj7
	 qzohGrzL+eDVccZswbUMDHDyeWLibwpkZAHM4MjKSc6WzDQ6KDBFbF6muxzweUtHgAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRRaVz4S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WuoyEMJs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660F3606A68D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 660F3606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRRaVz4S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WuoyEMJs
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BBQ61861097
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:22:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=; b=nRRaVz4SYdQq519n
	obuc32avrjscL5B9Tny3vBA/8s6GaIYCgG12gguZqbx9mlOjAOoydPxYCLrNs9Sm
	EhLw+lHNywv8j6dgRRaWxYLqgT9eR3Dl3ETmsG1/kp2PkKs2eyof7y+a2gxqkAxe
	pzgK/f2fYOuRAy/opmghRzJXqhEjvM52NPASaEPx4g+2zDb/wnB3uFfZu/QNFrM5
	fykbhcfX2+VHbWUMxJJYo/q6LsB8eoaJkoVoCjQx30JURG28Sb+0Tviof6fsBT0i
	0mZhnABO+rpCC2p1v1GS5NoZcWoN6/eTpkB9GxWDr54CciobFp9AHqhARF3yOZ6r
	Vi5fRQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn5367y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:22:41 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-56033a7dc23so2131141cf.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797416561; x=1798021361; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=;
        b=WuoyEMJsvfAAa/TAbebVF7ZVtllW3MGlBqf+YS6xWJedNvaaDC3qVg92Xu8vP2L3qy
         ZuqsBYzJP124/A4O6Sf/q4JykqqUXaz3/s5E6jkZQVmCuCko2FFIuQdpVDtLmusSHq6P
         LoICywvdIfXySZMzL4E1n5Ljj+3Ymb8Twp4LuxqF/sazuOISe0WaRV1FuL+nsaQbsDSC
         0bA8KTdxoTq/PYyFbXebtX/OVxf0KONwT/nFpXonpUJXfb1h4+5rB83fHOtS+gZtnhW3
         nwxptlezbQ4NMdabX7WN6hFpLjdSeiOMQoLAqFfaNzp6ocGvWqqwkGmKDwI5xnBMLPkE
         oong==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416561; x=1798021361;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=;
        b=0edawFMY8G/yGac/MWNifpVvBdm2X1wNiDnocREzvxvfvQv1DZHAqZO7CqjgS95hX5
         EmreE5hEKFviHdAVav6VQQ0jVDmMl9+JRpz5+6HrEEDLJ+9riy7EP7x6I2CjjRY4FiTI
         fQfRZ2YuPeJZovGQN/tkEsxsJMGQ+KzGKSvYfFl4Mg+GIxnzc+bo/7Fxs9gDYeug61wy
         bJF249NEnfNCKMa3mlGelF4uBdOI448A7RX/9zqE0TIVTOov/0cAK91N/4sqIpdbNP6x
         wyjfUvF9pllfEJgYTk6+Worvo/JobOmXKnJulUDXSRadxKA6BZFYYLzBomtuCzyvM1PC
         O0Lg==
X-Forwarded-Encrypted: i=1; AL+hErHV6+2dszi4T4oSxpS+OFx1rzLuXt6KL0QPw8xMlFOtGIHmyUAbxzmKH9/WRpjBuMC37z5S8QGG/vIYQFuK@vger.kernel.org
X-Gm-Message-State: AB4q+uESbzmqX5CPiy4RCGY0GBpw9DE6ALfKMaEu4udZ4Ho5Jt02sof8
	JWjTeazT0zAbohxvi0A4R1snFzlu+zIK88Qt5gfZerPkDkLDXa43MzxVaHbcC3SOKeLUFhItBYQ
	5B1REGeg2q7aEASPR1gUggZ9aVGoXs7P/AcP0QVL7PfD41te+abMcGPsQyzp+4/8b9sIc
X-Gm-Gg: AZFdTZfijA2uonplObuXxMjIRJyxLg4La/I2Q4833FQVdld8QnhGQfnqAftp9uX0Bh6
	QiV33fCSOD6dxU1CvLteVDHMfr/JxkQPz9tKNHKQZN7to/5xUXrW91y3E8lVmFxe8ru5O62LE76
	aIuWEEIRBbI5nWtfsty9YwikWALY6GyYHmeu/goq1qevNpspHEOX48GWPd1tQDTYakDK4JgR5LW
	YIzyaOfwKBl5lIcl1w5UDYEu9Ymz14UMk6DVSI66TEr9hsDclpH/wlfb4jsiA7AGbtd2RvHu6tL
	fkyFcZwTb/6YGzQtBXGqrxIggHNzqLUZn7YTgc+LCbofzJ6U+ZX9ZBVgpPq4c102UxJbqeajhif
	LoAUtEQQCYi5HJ8RsmYkx3w7uZhRHkfyX38/tShi2Zz3uUTygLakRPUA7rLFwid1unwCa0Go8aN
	yixmTziA==
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr52674971cf.2.1797416560564;
        Wed, 16 Dec 2026 02:22:40 -0800 (PST)
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr52674691cf.2.1797416560117;
        Wed, 16 Dec 2026 02:22:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf3ccsm65043966b.56.2026.12.16.02.22.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:22:39 -0800 (PST)
Message-ID: <645751ed-7104-439f-8e01-5d7fc382a829@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:22:35 +0100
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
Subject: Re: [PATCH v3 16/16] arm64: dts: qcom: sdm630: add IPA node
To: Nickolay Goppen <setotau@mainlining.org>, Alex Elder <elder@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
 <20261213-qcom-ipa2-support-v3-16-1f3397d83fa1@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-qcom-ipa2-support-v3-16-1f3397d83fa1@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: vcC8bIcEStw7URrLVAc43H9qMCinhMgM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX7xHJlUmQfhDd
 B4S6QmX9YZ76+1P4SranXgbSKoyx2QWxquITs3KnzAmqgHYl8wtgdYj9iF00K+ZaxU5S7l1rB7D
 fDKwoyyvysZopb+/MVu8QDE3C8+6CiM=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b226671 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=hZJ-lWvpJyOj25JA5RoA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX1KjIGiwpJU1M
 lEWG5m/LN2mpLByhtSEXWlo60XXgS0QePNugXvMw0Mhcez3JzIz6mCEGB7Z6p5aL4o3NQqd7lIf
 bg4asuJOgUT9s6hyS3j14utrcPpvBkQpFjyLaoQ+1NDQmj6CisrwZGVGQGAPyz+Di1+3Zb7yXWZ
 VLmiozL9qSKS23P2f9oe5uM3gzh9eaKfKR1YUG7RJ8luEFGOOy9YqyxlI7RiMprPbs8ruEYGMpT
 kHs1lJ6KGLoLcFo14zannO+iurbpEGlNABb5gXvZWj86bFBMSPtQSRuctNGCjy4E+EIG05P+MMp
 7WyxrB/4YdIRxFqECBpDwdo9dE6CLu5Zbsf7+nH67wF42ka44BRHiSEaiDhoSrjxGKCoSaiH0iG
 L7lCvMlGstAPHT8VuD0SxptLv2EWYOFeHOzJb6PnQgzSJBN30+qR8YH7C9fGLFVkl3m06zWIjyb
 1gktwCmWOCF2LhIfL2A==
X-Proofpoint-ORIG-GUID: vcC8bIcEStw7URrLVAc43H9qMCinhMgM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040

On 12/13/26 8:14 PM, Nickolay Goppen wrote:
> Describe the IPA v2.6L node on SDM630, including its register and
> shared-memory regions, IPA interrupt, clocks, interconnects, and the
> four AP BAM pipes, plus the IPA BAM DMA controller node.
> 
> The ipa_bam node shares the IPA core clock (RPM_SMD_IPA_CLK), as the
> vendor DT does for the BAM within the IPA block.  Because bam_dma
> holds the clock prepare across runtime suspend (clk_disable is a
> no-op for SMD RPM clocks), the IPA clock stays voted while the BAM
> driver is probed; this is a power tradeoff of the two-driver split
> and does not affect IPA runtime-suspend correctness.
> 
> Both nodes default to status = "disabled", as other Qualcomm SoC dtsi
> files do; boards that use IPA enable them.
> 
> The IPA node declares a memory-region pointing at a reserved-memory
> node with an iommu-addresses property.  This reserves the IOVA range
> of the IPA v2.x system table window (0xfd900000, 1 MiB) in the IOMMU
> DMA allocator: the driver maps the window directly at that IOVA, and
> without the reservation the allocator could hand out an overlapping
> IOVA and the mapping would fail.

What's the reason for this?

Overall, the patch still has the general 'midway through LLM
development' smell, please keep all of the notes and comments in
your fork


[...]

> +			interconnects = <&a2noc MASTER_IPA &bimc SLAVE_EBI>,
> +					<&a2noc MASTER_IPA &snoc SLAVE_IMEM>,
> +					<&gnoc MASTER_APSS_PROC &snoc SLAVE_IPA>;
> +			interconnect-names = "memory", "imem", "config";

In general, one item a line please

Konrad
