Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122664;
	b=CsPVAhOfcR8s2XqBHqmoyxxtp1BrET4rmrJJS1hNp+Q30H8wFKDnxbZA+cAN18d9Vcgv
	 6ULLP50d+YgxEC9pq2l/GhSMMT0JNTr5Y4wKM4sLO4bIOJcPmXDk1YpIyEvWS7K+iGRaT
	 Y7JOzrDW48imWP9XrgX/zk0GYDu2uVJm6JK373R9Z8PI76IiNUcFjzSrqakygxuUZi2xn
	 +JltPtbO1aLWb2ByXcMO7Z4Z5DXnPkk1Iu3TOz3VbctZ1iFMerGmycUrw7q9PvvK/flNI
	 xqHjMjnWiAKnaRqnEMye7GPDWqBSdA4L41UyAExC0U30HTGiHDGZSvt/smsFusdVzaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122664;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sccd0PSoSmDQhE5KrGBdo/YcCKgoRDVHqdUSW1HwOZE=;
	b=D5b7xLTq38ryMzFk5ft0YybmE/iiujA9Cmrp8bc8sRPDi1OoADRnglRxwCUDpsZE4LuU
	 DEz5D+mrfczlvV1Juupho9LkkXxLA8+TRezLOe3WeI5ORjB0xhwKK6dDNX+t31k5RZoSn
	 YuNyhAOjHjDvLCE+bFlwiabhbVEOwItnOj2YgvxgPlOew9CGgtqW+yqeiY5JpdFRUwER7
	 /HvTlMDmLLMfp8Ib9vK5lmzHMurHerBWSW/KsraOi2qOe7mTpsTRnF4XLlpRXtIYGlz6n
	 2k+qsWnlzCieaRNXqyj8rQMQx5SuyYF8XS8EcIoZ20vN9Ad+H+2LBhgsrPFrSmiinYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fI3TdRxY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=El7Jh3Cx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CD6606A329
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 10:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03CD6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fI3TdRxY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=El7Jh3Cx
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQ75w1099039
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 10:57:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sccd0PSoSmDQhE5KrGBdo/YcCKgoRDVHqdUSW1HwOZE=; b=fI3TdRxYh0uDTQsw
	vNwQ0Wz9vcA+FlwWYIazmaKVngRgDTt5B4XFVhMHrqj0ku1SjoKAhYL5M6wBanc4
	OvnDnTk3pxoISfHqEO65UMwJKahDM9c6ElaGyzs8Ta2UwoaR01x0fNKqx2zYX35+
	McoTG0x210H56NvlKKGxhh6PmKk8t7Ay0QajaXSo0CaLHSIwdhtCmkvR8LY1WWw9
	JNw434I01gsHiWL1Qgw/wBM7N3IAoidIQZ00R3ALKqJcyZ8XzQaR1Gqmgh6HrAIM
	GUCWLka3RXCiANmC71VJApLw02QJCVM60rAj35G0Swg5KpoazFnDa/+2VOYdAKZR
	ocfqhw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg8kjc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 10:57:42 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9308eafb465so2216555785a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 02:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796122661; x=1796727461; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sccd0PSoSmDQhE5KrGBdo/YcCKgoRDVHqdUSW1HwOZE=;
        b=El7Jh3CxU0aHgVs/9Pd8ZHqHqhe06dDoCyRtQQRZjg/V4U9GbNOUPaumKMRyaIxXXY
         u9WO80vI3mGv7BtF1aRjmqr9epumiiYfSrz+LoqqJlRluuwdW0Ifr6rH8jzQ1kWXolnt
         SNZWYSv+o9iuthKKNxRx2aXVPG9xTC56UDzEc+apR2nGmSHE6fPjDqvMXSemEujLdPlj
         Kt11mqaB6WYLE0ASdyhNHcTgpaZzjTKCWXHlfL7XIjzFjE2grP5fxbHvJMiIl4buoyOw
         SD8IeArtr/8JEDPYi7O/QJvP/is9Jhk57+/pLea+CNIl8FolHbRh/Ha+PJpxMwk2gekT
         992w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122661; x=1796727461;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sccd0PSoSmDQhE5KrGBdo/YcCKgoRDVHqdUSW1HwOZE=;
        b=PeBGHiuik/MqcbtqtUXBF6tuV0Om+tAYntUpkH0wuVeQguPvzEdB2JcVnBOpGh9usX
         rwHsExzwSObP7TGGJV15j8QsArs2LKlFtYeuVAkepELLDymDCkQH/8TTMvnZYphW/iQf
         ty9yktwpUBwSCco/9FsKCUTQ6QFIv3pbEkY0N6nALkrPs2CYVi6EYYBtaEa1ILtEFEdW
         6o/u6oI5MchewU84upS+iADQxCSIaA5zsXIPZOrC+pbREz7+GQMjSLZNGZYsrhw4Wekr
         E9WY4K4YVWO8SObVwm5jVazKUeGNe9SPNhRCZQsauO0kA0ssTsgBS6fPxsa8KJLGB7tS
         U/yA==
X-Forwarded-Encrypted: i=1; AL+hErFBaTy9RQ2YfthgkS0udF3mugYgGQhvyAaZe1AH+O/YVWbA7VrL3wmCPfxon2wULqTRhQBMvtijKlT3JjCd@vger.kernel.org
X-Gm-Message-State: APuU4Z+DFp2a60hfuQPbDQFt6v4LX0OzH2KmShG65WLqpq4j+xoaJHYK
	kwtUXqshusuIU1BIoBhyseepj/EnK1fA1aPH4X+EvHD2q4vhK7SnIKJilvGBDxRMAdtg+35wDDE
	zp84Obfzu+IqKxZFWzkXZ8UPESa9CbdWRgiaEQbSffRv4uzx4oxE8sUeU3VSLXWVbzxpg
X-Gm-Gg: AZFdTZeMOK3ZiR3ZFuQmceenJYaysKJaXoYLO5g6wEArpwKPTjtZTICe2T9E9pYZoBa
	0NOR4CZ9Nq3C3aLjPKk3DNoI2wn4ek2BPOGFpwRgqUualS1y7UoRr0FAnh0HNoPIYZZpPGeAccO
	az/qVFD2AtVulULZXlr2np+Xk5FmPgrNpPA/JXm4cnpkQHDau5yItu3cvDya8es1C7C/frOni2V
	kuDPHY+gHY4hSmeNEy4PxYWyRsnVVEnJZzv7ELTU4XClAAXSo78oeColWSsv9mT+hpHyRBRl7da
	ldgXI5DB8I5HZfFIlPszqzrr7yjv29C8ACM9DZNqykw171VyQX3aMZmWZQDJCTmZ2KpFw+EJMDt
	jabn4eyW7qBLWvKKHt9tBhX5xk8HI4DwD/FxzfI+iqQuRWaeYH0jftNEShapah7Ia3/pl2eeINv
	eg
X-Received: by 2002:a05:620a:2605:b0:949:9f1e:d8b with SMTP id af79cd13be357-949ba99cb12mr6464666585a.16.1796122660679;
        Tue, 01 Dec 2026 02:57:40 -0800 (PST)
X-Received: by 2002:a05:620a:2605:b0:949:9f1e:d8b with SMTP id af79cd13be357-949ba99cb12mr6464663685a.16.1796122660187;
        Tue, 01 Dec 2026 02:57:40 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb906817ccsm641732985e9.5.2026.12.01.02.57.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:57:39 -0800 (PST)
Message-ID: <21ebf9ad-67f4-4772-8fa5-d290fae80c2e@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:57:38 +0000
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
Subject: Re: [PATCH 1/2] ASoC: qcom: q6asm: fix 24-bit PCM level via media
 format V4/V5
To: Riccardo Mereu <r.mereu.kernel@arduino.cc>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Michael McAllister <me@michaelmcallister.org>,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126115738.1765949-2-srinivas.kandagatla@oss.qualcomm.com>
 <20261201105202.143108-1-r.mereu.kernel@arduino.cc>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261201105202.143108-1-r.mereu.kernel@arduino.cc>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: KVGxhaoZaWIK4cFUsqhKyIqlvZVcQtvE
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0ea826 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=WZlkAHEc5FJ4Ri7OxsEA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MyBTYWx0ZWRfX+Fqbmvm5KuEH
 gh11qiRp5novOJn4M3YMGQFkfc7uHeeDSMV4gG8H7zZ+S7OaClE3JWDAr5iuwiUbZSO0qckG2Px
 WxGVLfbd8mm53PV4f4PiKxopkv/rWIOrPRp+z6DJCBCmZmOQnOcnFtlYbwIBa6wAezsUx85u1Lt
 mg+7HbeHPL9P4hENUs0l8GorclIJ2Vr/3O04y1oWcky7xD/ypDH0yRXqCIkS1vPNeWYb9xFUGpT
 9D04/72N26uYro/Mb3MuSFP59O3YbiOydQUCBNZcNy465JHq62diQ65d4AZyRMYjgLJNtmytn1z
 VurKwhMUFYsACf0VeRzQhZO0uSoKacUWpNFNDOleQlSL3NdeYnL7g55pDcT8H1RTWj93RTfYLk5
 pfUaD3IfUpvuyf07CJPFuPyUtDgVao2Ik4tyg4ewSn22U1palcwJs2r6pVkBijjsosE37iyXaNH
 5Qcisn+I+UC59UYFAfg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MyBTYWx0ZWRfXygkIWtbH603Q
 pcjEY+W7rqgDMysi5TjB8UkKtAE/zoN7+2Euw2PsnqiRU24kJFvc5zCL+LZW7OpqbznoA2mWkaZ
 5aCc0mSxckCu/RAZ5gONHCA43Nb9pJ4=
X-Proofpoint-GUID: KVGxhaoZaWIK4cFUsqhKyIqlvZVcQtvE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010043

On 12/1/26 10:52 AM, Riccardo Mereu wrote:
> Capture moved to V4/V5 too (__q6asm_open_read() and
> q6asm_enc_cfg_blk_pcm_format_support()), so "no longer used" without
> "for playback" would be more accurate.
> 
> After this patch ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V2 and
> struct asm_multi_channel_pcm_enc_cfg_v2 have no users left in q6asm.c.
> 
> Unrelated to this series, but found while testing: since commit
> 55207a5b6959 ("soundwire: qcom: add multi-master support") every boot
> on this board hits the WARN_ON_ONCE() in qcom_swrm_port_target(), on the
> first prepare of the codec DMA path. qcom_swrm_compute_params() leaves

This got fixed in
https://lore.kernel.org/all/20261125103825.936939-1-srinivas.kandagatla@oss.qualcomm.com/

--srini
> port_params zeroed for ports whose qcom,ports-word-length is 0xff
> (agatti.dtsi has several), and qcom_swrm_port_params() then writes
> 0xffffffff to DPn_BLOCK_CTRL_1(offset, 0). The write itself is old, the
> WARN only made it visible. I've sent a small fix that skips those
> ports: "soundwire: qcom: skip DPn_BLOCK_CTRL_1 for ports without a word
> length".
> 
> https://lore.kernel.org/r/20261201104714.142340-1-r.mereu.kernel@arduino.cc

