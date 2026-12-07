Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632895;
	b=4FC4DNc1kVnPEheFzS98g/rGROr9VSDs7Bqt2nz5eK6wElUUPGDDxRPipwxTFSD8CWGE
	 1rbyRMyXkjg0omKJdMJmzk+g1yJ343QcemdLEs9W1ZJjFMy0Xoj/FGLIpLvCLjO1j+mQu
	 gSkIvcP1cIsjIaiYLxscElLviPkicFEY/fB0RIVfZTUxcLBaSi52JZN4E/5CgKCUVq6RS
	 PBBS41YszOtCGM+RF2mfkj8c9J/6xCMMuLTSccVvkVyOZSPXh/inzbkFvrOZ7fOOOxwR1
	 sZyy2vIRduubFmHUUN9He2tOR59WENa+5zO4NWOKuaAoomLLFoFWIUnOe6FBHQ9bNIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632895;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4xEXclT9EDaFLg8CL+YN/2+FrtTIjDE3Z9QRHwOF47Q=;
	b=3msDELp9Euxixnj1vD2WVcBWvTRagckU6r/nzApz2+ACj99+nNTX6b7e6AbohhNz29CK
	 qWs/l4yCLX5jgup6LK2TYZNA6gZl92sX6c7b6YldOCqW7Gg5Pv3PHOOiBs6/vxK78rDm7
	 586BKylZMwbGS0SPjKFmK7NM7QGplaTRvTm9edDWteSWM38B+buSJ/YqGm2QuS7lY6WZp
	 aKlsvZBSh9pn5c5jWxZ7PmsO5Z49WKotoavyqFD5PO+fqhJhmykXyMl2K6gTFnBN3doRR
	 3EtAqptFTaKENQuRXyFD0HsuKCKZinVIyasiyu1rBM5m0SS8EDBbwI/CqI5LcGLftOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RumYYlfg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WeFZ5jOD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E22606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 08:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7E22606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RumYYlfg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WeFZ5jOD
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jrnd3274695
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 08:41:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4xEXclT9EDaFLg8CL+YN/2+FrtTIjDE3Z9QRHwOF47Q=; b=RumYYlfg97NIJc10
	dkCgUm+Eg+WCUT0DpAgBqKpSeX8a9oof3HFBLnzjCjw/pkN8D3VBXdlYK3HRI6LY
	YJ9222DOm8JEY52CgZuMp2Fhfl04OH7aqLjDAiXFJ5FdUThswHWoM0cRqi4fxi7m
	rRSCg4C7X6sY0FByLlpSXYWqlKOnrNKC09MumV4TN/FhVJpelN8bWVG/eM1w5+2u
	8Sgtvcwp0EJfW0ug3WZQmpcYBpDdRWGOIEWcGFhQyunSIoxicK3tddiUmT4l6vOu
	LSOYJ2zQSr0VZFG1RvVeQm1LMoLlHJpKYVe0GTxBDg9xuTwdDyqhDwGUmBg6xp66
	onjaxg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4xpje-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 08:41:33 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so4628216a91.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 00:41:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796632893; x=1797237693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xEXclT9EDaFLg8CL+YN/2+FrtTIjDE3Z9QRHwOF47Q=;
        b=WeFZ5jODzEQz6K/ESIF4N0+xFTh7DV0RAYTgxqxSWVSKAXthuI4rrMyWwMc9RoiCcG
         sNEqu8qtnQFhx8b8vorywi4cu+88Wy6bjAx8cFAzDabIvzBGltQOnmzYwUAIRDbeug73
         kwgTBiMG9Ste7jFjg+cfXaFMvu021oD0Q1Lrw4ANqbTVQAPNoLIyQ771I0urOxj3sK/O
         lcMd04u58HukBpYWM0b4n6W3DuRWBybv4NDJ9e3wesUz02M4NfJwWwcY+Ng2n4AhYJSb
         V2g8zwodCgKazQxS2Pzyzdop2Q8O6tiWEnmPQWPrgrZbh4RTLMVeaFMD3O8AxV5ktCqG
         LQNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632893; x=1797237693;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4xEXclT9EDaFLg8CL+YN/2+FrtTIjDE3Z9QRHwOF47Q=;
        b=lPCDP9/NY00FzPOSyujBj58I4zz5wUzR2t2Z7gqiulfHK5ECsWK9yuGXmZwCMTyZq8
         +FVQj2Cbdtn5c0E3RT3AnB9wnH4tyfMRdcHZZmX0O43Ztp9boRaOrQFoTAxrRCwrfdVm
         bDt1BfxMCgsbgX9oLF/cziXSeQE42x4+NMPTjOLcT4xDs6Y7iLfFua/aQmfmVeMD7Sgg
         iN+nQ78+RatEDummR7tN93xz0UNuAscRsaMzX4a8f5lZO6s8ljFQRt0+xgeRD20UDGNg
         o/Q3v+6/efe4JkAOZMRg51wNzTu9pckkTETndbmuAOqlF8buHoleqZbVQ6kMUIEBBlIZ
         Z4kg==
X-Forwarded-Encrypted: i=1; AL+hErEzhMDB8qdElmod2BzRA426EZCGHm4tbWPu8RGZsoyu2JgAS2xJTluMDAaqI8wFh3Rk4X4pgRBzWYcuBqbr@vger.kernel.org
X-Gm-Message-State: AB4q+uEfKBAHRnFvS/M0BEGB83HaTh+FFb1Uv03bdms/OjOiOKCfAWqb
	hKKWnmxgJwCpXaRTa8qdomPIerjV063Gj5vRLB6g6wIV5ns1D0i/TH5PCjr0lbIBPC5q6Zc26m/
	tTImKn+5U0Xlvo1ubo9VqR6gh64JtBchoWYS68L5NZSqA5QHyRsLenD84d6FL6b+Qz2nq
X-Gm-Gg: AZFdTZdonOHOqzvLtUd80vuQuIMR+njO+yCvvILw5eay6RVxnrysiYElWZNAc+7IOUh
	OD+RnLWKY/7vKTaDRty7q94tmHxW3OCKbKoyhYn0bNHu8UG0g2uP8KjYwQ+iKQZazNCbdeIfMEW
	PWx+qhi4otvXmgX9G5q6aJzgEPfQNQLSm2LnP+nJkGaFFA0BYmjW2H8yodhhEnpcWJD3tzyadyr
	8rlRc5lnFJLdvxUebKjU4vrlB/YBnsD0a/cXy/1ZAtnQf+p6aRgM2AhpeeMOLd5xpoDPyGOZR6a
	yg62q8npQ8yB+E2rj2M4KsX75ZFAq1sBIsVPxAkEmqi7JT1iwEHZvOiB65KdlPdDKymLUSxPrjA
	XLZsY6DlwdhhqmnNyDv6bd5oIoupisy8sI77pcitfy/Bh7ZwJQvF7eCMoAxn4vLJeRFPQetdgZp
	oLfZ6b
X-Received: by 2002:a17:90b:394c:b0:3ab:36c4:b502 with SMTP id 98e67ed59e1d1-3b5e06629a1mr9163179a91.30.1796632893177;
        Mon, 07 Dec 2026 00:41:33 -0800 (PST)
X-Received: by 2002:a17:90b:394c:b0:3ab:36c4:b502 with SMTP id 98e67ed59e1d1-3b5e06629a1mr9163145a91.30.1796632892676;
        Mon, 07 Dec 2026 00:41:32 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15bc2sm15763858a91.3.2026.12.07.00.41.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:41:32 -0800 (PST)
Message-ID: <535866a8-b5a6-4f89-ae68-125ed49e707c@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:11:26 +0530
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
Subject: Re: [PATCH net-next 2/3] net: wwan: qcom_bam_dmux: use DMA transfer
 size for RX packets
To: Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
 <20261203-qcom-bam-dmux-qmap-v1-2-abc2e80a03af@oss.qualcomm.com>
 <axKSgIkcbRwliRni@linaro.org>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <axKSgIkcbRwliRni@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 5UFGw65htf_Fo41BjDpegJmf3dz8pwcN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfX0hXJShjdOzX0
 MCqK96eTNJ9DWfT35gTiICqSb3T8ni+E5vQLJrqE3b8JpgfHSoGZys+Q74ePZbkooIS+eP4PFBd
 wono9SQ2GmpmP3ZCGT6DEmFpcvPYdZY=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b16713d cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=OI7HdsJukkwcRUpTfaoA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: 5UFGw65htf_Fo41BjDpegJmf3dz8pwcN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfX6z04G1PerCYx
 qzO9pqrczgV5TEEoZ2X3qyyxugsOVgXDYRZnJyA2wKGCKclfa2wDnKdb1VkXKLP8+AiszFEOXbN
 OJDCcpJ32lkho4W7JbotIz/yYiHEcKzc+3VuW/X5X2eC/ODzuEHh+4x0sDZH4kXwixrL8bNj2kd
 UH6E9cIYg6qY4efyUhFcFeYz0DZXn/XilBf3PWSuXC915C1ow3edAYfoEPoPneqcDTuopSCWYG/
 U+sLNPu1jagDznXVf9kx0JTsKo1S2BzbGHCvvyQ42NYicaux7P9ueyWypuy2oP22YqL77GCtVGw
 7E+tU4o9nijQJFn5sL50WIVXING8LVG+IGzDYSxrpS6J1onCO57fIG1nY3POrTsxJNqKsrJTrAK
 OHURsM+7clN2BoCvfyNS4pN2/YaGyhatTgkHwnq+5oKym+3Oovki5qztapsx/xu+1+fU6n8Af8/
 N7mtAmNA3Kho5V6x5fA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070024


On 04-12-2026 03:44 pm, Stephan Gerhold wrote:
> On Thu, Dec 03, 2026 at 09:40:53PM +0530, Vishnu Santhosh wrote:
>> With QMAP, the multiplexing protocol handled by the rmnet driver, the
>> modem sets the length in the header of DATA packets to 0xffff. This
>> means that the payload fills the rest of the DMA transfer, which can
>> hold several QMAP packets. The driver treats 0xffff as a real length
>> and drops every such packet:
>>
>>    Data larger than buffer? (65535 > 2040)
>>
>> Get the number of received bytes from the DMA result, and:
>>
>>   - drop the buffer if the transfer failed or is shorter than a header
>>   - take the payload length from the received size if the header says
>>     0xffff
>>   - drop packets that claim more data than was received, replacing the
>>     check against the buffer size, since a transfer cannot be larger
>>     than the buffer
>>
>> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>> ---
>>   drivers/net/wwan/qcom_bam_dmux.c | 38 ++++++++++++++++++++++++++++++--------
>>   1 file changed, 30 insertions(+), 8 deletions(-)
>>
>> diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam_dmux.c
>> index e1cc3038a724ee2a3eba4a9d97715f1f5966452d..a7d05b1b8b1230d1d54e9a7abcbc16a16681797e 100644
>> --- a/drivers/net/wwan/qcom_bam_dmux.c
>> +++ b/drivers/net/wwan/qcom_bam_dmux.c
>> [...]
>> @@ -593,9 +611,13 @@ static void bam_dmux_rx_callback(void *data)
>>   		goto out;
>>   	}
>>   
>> +	/* The remote side may leave it to us to use the DMA transfer size */
>> +	if (hdr->cmd == BAM_DMUX_CMD_DATA && hdr->len == BAM_DMUX_LEN_FROM_DMA)
>> +		hdr->len = rx_len - sizeof(*hdr);
>> +
>>   	switch (hdr->cmd) {
>>   	case BAM_DMUX_CMD_DATA:
>> -		bam_dmux_cmd_data(skb_dma);
>> +		bam_dmux_cmd_data(skb_dma, rx_len);
>>   		break;
> We already check for if (hdr->cmd == BAM_DMUX_CMD_DATA ...) in the
> switch statement here, so I think the code would be easier to read if
> you move the if statement above directly into bam_dmux_cmd_data().
>
> I'm also not sure if we need to modify the hdr->len at all, since this
> is kind of a header/struct owned" by BAM-DMUX and not us.
> bam_dmux_cmd_data() could just read it into a variable and override it
> with your calculation from the BAM if it's BAM_DMUX_LEN_FROM_DMA.
>
> Thanks,
> Stephan

Agreed, moving this into bam_dmux_cmd_data() with a local length variable
is cleaner. I will update this in v2.

Thanks,
Vishnu

