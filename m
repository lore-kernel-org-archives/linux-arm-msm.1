Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202249;
	b=5tJGADYDKDI1uqkuXtbuFbee99VhRpiTyKxg2b4bpRiAgTqprmLwaqRR+bw890B0yBrO
	 Gaeshrgm1JW1hgyBPRW2X7wB3p1oxIVKGg5nrp6EtzmDAZJCsbfnh+EC88vxwGOcOsegm
	 AkY1qLMUiqGnDnB0NaiMDirxKe2REfukPgedEmiw27mak3qg+sSw/RPjKR0EX5j9ZREWy
	 B1JG9zOhkmJdSwTrntnvSk1UEoSKD/ZbVmt7bg3c3qezm0vBiIE9AKTMS5IuyNBtJ7wb9
	 hs66RT5AtvJbIFq7onSkmoqQJX7q5YN62Bb4o0Y4I6cBMnDIRqI/4K6Op7jhv6IWnlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202249;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1jNyXLLt34iTG9cr52fSwoZ/8hGzwbC1pefoKIoTa9s=;
	b=nfvLHZs9Q4tdAhOoVRptDyn6R/ibPZX6gHQ2K3II1xdJ1Ih7IqCMZzn0QFeWncQsyHJN
	 9mZY3cfCCEkpYLxZH8bVVfcnNY6WySl5QZvqeE9xve2/GtAzxjtCwV6T8AEbLHzerpDjO
	 SVWYSKdIQycDbbAlLfNgUOwr/3y4iAHTx+9K4TazDWQuCsehCamtHTuypIbDitN+rG7fV
	 B6JWdPyaLs0q//RIKJW69zp+DWSE7ivyNvp9c4VF39ecx0/iAwOdglJuN8MF8p27NMEVY
	 bxIHyRFosj13j/cq34qdjZs5Z7SCoAoouxel289PSnnE+ZKx7K7MBfrk/tsH0tGWNfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A95oXTtX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="G/YTimxZ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF83606A33A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 09:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEF83606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A95oXTtX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G/YTimxZ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pLoK3193156
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 09:04:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1jNyXLLt34iTG9cr52fSwoZ/8hGzwbC1pefoKIoTa9s=; b=A95oXTtX6FtzvPqx
	XSK+4Z9ervJGmwwWpRmciY+G7IIRzzbYZ+nx2QjVgfpmmM1+BElBSRl3tu3Xlp8o
	Gx/zYJVsiPafpOgkbnewQ1x0MG/2p1c2Z2NdSkea4/suP9cU6a4E1XM4xt2lC2VU
	nqfkXZLj5EsIAXdSCKp715ZcblxKJHcLoyJxh7RcG6jxX22cFpg+VG5ol8P6AsMn
	y7rnA228bcnU6dYdvc8kFw/rONttjUuSIVq5SwVNokIme2Pgx7NSuygvUGt2zokK
	5TKGyDPmN2a2AL+9VMUMQfi03f5rn1ImoVtw68OerxVFCyWBJC2e1Af6EuNPvNAh
	+PfHxw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m92r4a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 09:04:08 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a39a014daso31863285a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 01:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796202247; x=1796807047; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1jNyXLLt34iTG9cr52fSwoZ/8hGzwbC1pefoKIoTa9s=;
        b=G/YTimxZHVyuNwHqT/6PKhG2PU6wkmzQcCeuqEcdkNz9N3kdtfYQwjfUvIqDo8+4El
         ho8wlLZm6azFoX5Q2tNqiUgh4bCdNOicyCvdkI5BFNr+ggHn2e3oBwElAFZZPxd0nDZv
         /T6BRyWo4FDqzr2qShPaqx1f/Mrs1z2xxyL6XRHNKmmV+h/9altPPb6hBLNDzUvQN5ZH
         lfmD/okHs37Z3GGrK8bgjb3sgJ9vZr2V78sA3WoPXAIP2wORHbHpZmMiaM918B5olvMM
         3Ms7mo/7x0TO958kZ/uZ+7lkKcTkkA1JT6AShOO4MmF1INt+Nrc/9VV34h8F6QpP5uR6
         0CMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202247; x=1796807047;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jNyXLLt34iTG9cr52fSwoZ/8hGzwbC1pefoKIoTa9s=;
        b=V9ObZu4leHKgvQ4AZSRQlFd56/6Yb+cAseeRkGq3CLivIe7eeKN4aMSPy979vtAqB3
         y43IQ5trKr3MMO4PbZTYeP4O7xTKPffLjV9eHZ0qZn/qrYnAL0EUGZslYEgqc62iVrgS
         KX20G4jWSWcnNZW53DyaHgcnQBe+0m7j7jRt6/ty8l8t+2VfcsCsfcDsX7BpmVx5trV3
         Kd7dp0OvEEXiLMpbTmLmwxycjWP9rnhNeIAa3or6NWQakcltpgsKVpJmDWW7sp/zaVMz
         qtjzHerpltfoRSwVp0R0WBVr5+wqznnhCe2VpA9vTEVCcUbUAAPoNEVAICF4kzPyHKIY
         /Zkg==
X-Forwarded-Encrypted: i=1; AL+hErFUJ2Ly1mL4Xoue0JKoHYs/1dip17h0xgKjVS/ZnrcR6ljlOkusOQGpDBivvCFpEgV5MUUdmnPBCDIszWYW@vger.kernel.org
X-Gm-Message-State: APuU4Z83WUCAWBDLcrny3PmXRVGGeHgBSJ/wb+oVNk40msY9SDA7lr/w
	ufHWE+F2TFnO4CVvCAWqROac8oAcpvTloCMIjLLrdrgyh02xRRYconP22qeaMKEoHaT1ZoSiiCj
	qZck9U7z+zG3hcxF3mlrU7KO4BQ2gec8fvYK8q3avu0eeo9K50BrUhiP6cdKVRAGRD1FgQtS8fq
	pc
X-Gm-Gg: AZFdTZf0LPvm5Ey3lV0+eCB7iR5udZf/e2kWPWYiFGaG21v+88DkjwwD1z2JRxgcaG8
	z3pQJ7tUf0YaYMMpMU/WMkU77gpvwvnLHZ4Z5lk3B4Sn8jN0Lwpcq+E4pY61rbBxerdgKGVwoNN
	JKuO3jMQFS3VvitZ2lNYyb71ZwhvAo53+pUPaJelyTs2uKBoLUrElrZf7y1J36v4AulEyGUSmzc
	IS9HUXk+QmGcI4Swk5M01v7NKLGp6q5rzace+7xl0Z2I38jXHKPpa5EYRjVcomi2VNX/JyI2RLe
	ytEvncXdxBurX5NSXesON09JtkElDk9uAEjJ4nOtEfs/i0qMn7xwV6S6dqVlCf0uLMh9U8ytU22
	bi2l+gMxeT/nFnPLxQ7ncjrZz2QV967aohldnL4cT2Fh7ZF2KmAB+w2MEkHB8DXy78fmutg==
X-Received: by 2002:a05:620a:8807:b0:93f:740f:5a62 with SMTP id af79cd13be357-94a410cbdd8mr2230504285a.6.1796202247304;
        Wed, 02 Dec 2026 01:04:07 -0800 (PST)
X-Received: by 2002:a05:620a:8807:b0:93f:740f:5a62 with SMTP id af79cd13be357-94a410cbdd8mr2230500285a.6.1796202246843;
        Wed, 02 Dec 2026 01:04:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1aca67c8sm9748447a12.0.2026.12.02.01.04.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:04:06 -0800 (PST)
Message-ID: <02f50d90-7faf-4eee-8ef7-57856a031731@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:04:02 +0100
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
Subject: Re: [PATCH 5/6] ASoC: codecs: rtq9128: Drop runtime PM reference on
 probe errors
To: arina.kharlamova@mbzuai.ac.ae, David Rhodes <david.rhodes@cirrus.com>,
        Richard Fitzgerald <rf@opensource.cirrus.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Charles Keepax <ckeepax@opensource.cirrus.com>,
        Zhang Yi <zhangyi@everest-semi.com>,
        Oder Chiou <oder_chiou@realtek.com>,
        ChiYuan Huang <cy_huang@richtek.com>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
        linux-arm-msm@vger.kernel.org
References: <20261201-s2p-asoc-rpm-v1-0-477189293ad4@mbzuai.ac.ae>
 <20261201-s2p-asoc-rpm-v1-5-477189293ad4@mbzuai.ac.ae>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-s2p-asoc-rpm-v1-5-477189293ad4@mbzuai.ac.ae>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfX2mkqRABOTeWj
 XPrjkgKFVkPPUbq+J19zYt7IeGoI4qjzdfkERdCs6l07HvPi+T9vmH+o0f/XAxdmRQARikGSEl4
 5V8wSHYZbmraeH3eEhx9Fpo1HqUH9XrA11dbaRBXDGxWGidRPy2U+F/2ygDW9urUMETy3t5/Few
 1OtS8U4AsnzhvNpkwuANscwhx+k+qhVS4h+QAjkcBfk79nAnRVnduP7TPHh7Lt1Kyj7r0O+MySD
 h2sLjf2Dv1Kg5INM8qV7BDWXPVseiGLsuiWKt/sEXLJhjbdojB7GUxbtq0c8JVE6T2Yim/D0t2o
 LcdcX+4N6eTuyOefkgVPFFqzKK0BAwD59c81a7WVzoswoOSZP5I7Hv5Y0qx4kqTZ7RSkAFjvuSY
 BTpVxUv2msuscuvtgqTs36vHjyR0eFZ4q06GoIvZIGoqVzxGjdn4p5LgS6i3tIf+va1NX2QvDzU
 ou10uW6Yzyon0ynLK4A==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fdf08 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=CFl0P7-STyqBSabzplcA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfXztvW2oQBKK/4
 vXx+Tm8gpMc+Tp6MVNkdWdwOJcWYLeryqHC1CBfPdwE0isU/ldTnqHSLYdM9Lu+JlYTsQiuz5qc
 kMQDudq8nvt5iaNXXlLwu+9G0U/oGPQ=
X-Proofpoint-ORIG-GUID: qrhrKMfEVd2f-vP9KytECPLdIqJNpG7d
X-Proofpoint-GUID: qrhrKMfEVd2f-vP9KytECPLdIqJNpG7d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020035

On 12/1/26 8:07 PM, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> rtq9128_component_probe() takes a runtime PM reference with
> pm_runtime_resume_and_get() and then writes the init table and, for
> RTQ9154, the AUTO ULQM register. If one of these
> snd_soc_component_write() calls fails, the function returns without
> calling pm_runtime_put(). The usage count stays raised and the device
> cannot runtime suspend.

This is a good candidate for PM_RUNTIME_ACQUIRE_IF_ENABLED()

Konrad
