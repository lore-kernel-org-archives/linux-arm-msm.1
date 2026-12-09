Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810768;
	b=w9vdN9WD1Rweh1QUPr+7X62Vh8oUQp+hw1eOGUccYrG2mwpWbuGQZyVDW1NvbajaC0Dh
	 KP+KaZhvyJB1y1MoJsdjC3FR4bqa7YWR9iqZUvp4s05ZinsBfXrLGIb3JpmrZRdhoAG7a
	 9Bi6955ffUaa5cvDEp02Ra3wJUX+DuHZECpTJYNZxLN4NT+7+FXFG/ypxDYHCX2HB8mRW
	 a+rkWjvlAlNYnMa26Xjj5dj3Pk16o1bw4crv+7yqUpv/5xvfOyfoceMTneHrkbdufxjYQ
	 0x11eibxFNsoMcDlsWiOKl8BG+MRe7D9FmIg8r/DM51ajWX5+YdqLFhuDMMCGYQwoyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a8A7JF/YQQhX6FOx6doletRAG3CqwKoHw1S1tWJXDW4=;
	b=fr4kfjsNBMflsg+9/tjPpIx4HxzfGLpFYHpI9oMQvOINB3MhwM1MnIwz+3KT7EI//mu2
	 RExPgUcy84JtpZEJUe5Drl+qvYl7u4ycLqzFXlbiKfuViQqwUE7SvsEFJ1s8iwDN4p35M
	 TXpY2vkN43xr332pkc380kldXfYsMXlv9bO+1dJ5ORyEeCi0O0hwVV2gC5cuPUcBH/sVk
	 BNJ5c6WnkdBNbpMH7kfK1nj4w94TIbxjZcGmRanHNbjlvhRxb2b203C03v9crosWU/aSn
	 Y9yCeVgeVicYxQKQssIQpessJR5asVupsRuW6n4lIJaKD/wCEY8T28xIIsGTyccZqRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHPzVMog;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="M/5zHDqm";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9A8606A330
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 10:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C9A8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHPzVMog;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M/5zHDqm
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aSx71111170
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 10:06:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a8A7JF/YQQhX6FOx6doletRAG3CqwKoHw1S1tWJXDW4=; b=FHPzVMogq+mkWBKl
	7yjVmYDideIQYGQf+nEu9FsgQHNstKJeFbnAKQACVHp7ZaD5oBsjd8P+2hHlXdst
	+X0d52Jnnue8x2kpiNEbjZ1ic1bjrcznSYtSUrrvsMwe2gkWobby4g2PnU0yhvfE
	id64GtTYQ4MzF1wuuHD9JRXEJu53LYz5X/JNwsXQrPQ1dpZZOKI7mv6J2VO3+Mz3
	ULEY/A7NfYUJPiG/3VWUUcJsSlBDKhnRPyCqn6eSH9JilT/YS+JySwnJKoRDzkyw
	c9r+lJOmtWsMk1X5fL2Cn+Z1pP2mhY6UGY3aWq20lL7JRdI1X+GATV81rFHOF3n2
	KDX7bw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1b0vt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:06:06 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b494fe37e8so155478a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 02:06:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796810765; x=1797415565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a8A7JF/YQQhX6FOx6doletRAG3CqwKoHw1S1tWJXDW4=;
        b=M/5zHDqmv+uydemzGFl6zlU0HnyIudYmIMBBHkv1uqjMxVuabR3e2DGk4Ltp/+u+MH
         PtsD3Ckl+hFB2Zib770LkaOtHw1APAlhQ8BPS3+RNAYneuF3yFwX/CuHtfDfFiD20f4K
         4btPW51T1JuXtKUgx0nfpDdYCPlMINmHfKCqFHb/2v8LDOHrKVpKOaC4HH7PXT1K6H3V
         vZI3LTDlL1h+Wbcr73NKhjxITUY9VNZ1NKHyI40sK9qbN/JtpUbajYkTRalFJxEHx/aJ
         7YGJA+LKOWZf0gfIUaDh8rsfKnNWwRKFpdt4dQt1GbPNF86UV1X3Yb+8DCD2y8RRR9oU
         rvIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810765; x=1797415565;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a8A7JF/YQQhX6FOx6doletRAG3CqwKoHw1S1tWJXDW4=;
        b=YaP/5b3VE7XCNC6D9dCrDHbscczm6sd3oEc1E8GwHY3QohTAfWROxcvi9FlCRpnpL2
         uTki5758h7rhIP4mnzWgxDRuqc9GGU96XcwndX4ggvwccolXuYdZOEJzGoI6iXV6bZ9D
         A8ukVXI57NizhQef3W3KFbT4DF+LMHhLvJP05+WUkKO3vSv9+2LYSCNZJeUMmNDlPJ7/
         RFTOGIDFx7NopmEMvZhafdihGyfNHe4RPfiByp6Ks+MQccahLiA/xrpzBxl/ZyRF2/Oy
         Bbbi929ZBwuqMwL2RnUjzaxI2LFjlKO/PjkZ66G1EW4xPI8Pv9dAzgM24PRpPtOUaQmn
         2P8g==
X-Forwarded-Encrypted: i=1; AL+hErEgD39YOjBop04+aBm6PXDDxygqeajdj5wNAp3rubD5enRXDAJKOTqNVC1Uh2xxn3hRhq7uLQFKnG+sYqGK@vger.kernel.org
X-Gm-Message-State: AB4q+uFNpodFP6i/yd+fVWC6GkfXujbYpbZlTvj4g7Z6SqmSHLKOZGWC
	HJHMX539iRR/2f3BUIp7pdaETR1LvptRyaOOxLET5/iYYoRk+rcErcQRJmSdpSno4uQTKGxYCN5
	IJBktlEGYdvU7PKdgm+XNF9kTEQ752yThe1ErSxJNMk6cedqrgyqFrQSYuqA8gPPm0ZhW
X-Gm-Gg: AZFdTZf5EJIh0lJymUl6oC+oTeXcxaKJfTCQDysxrF1gHxgRTq4gJqylCB2a0YY7lF6
	+aSe7NDViZn3uYP3/9J+AtTXa7XC0Nb1HGmfdcQjjquwadWwMKLvxi6BGLkIm9oRDsVFCcZPjW4
	wEW+tqn20w4ENztkyB/CWbL+TeuvgI3UH4/baB/2jV2mLhkfBTxa982OalKNjlm+4i09P0kTI49
	qGShxELpW0HxtlOM6jAPJdnlg4rsbPGyY0KOgZF64M1hOR0jkf8Rj0mEB2zIckeIvsr7Vb2h8ou
	4I3+fNzOZp3maubLvd3PCuT6qIWnI33O3Z7kAkr+WWX9r4yGKV6vZWHYdIPxr4ASHqFBWwIz8Cb
	+xg+OtXJmGa/glSKfE2kpx51ixmCcm6QjGqiyC4fZfuJV5ue9ftsfUXQxLeh06SqAWgh65TqW
X-Received: by 2002:a17:90b:1dcf:b0:3b3:bcc2:490 with SMTP id 98e67ed59e1d1-3b87f8e4a55mr1649450a91.1.1796810765225;
        Wed, 09 Dec 2026 02:06:05 -0800 (PST)
X-Received: by 2002:a17:90b:1dcf:b0:3b3:bcc2:490 with SMTP id 98e67ed59e1d1-3b87f8e4a55mr1649394a91.1.1796810764578;
        Wed, 09 Dec 2026 02:06:04 -0800 (PST)
Received: from [10.231.195.100] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8845fa47csm1526705a91.9.2026.12.09.02.06.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:06:04 -0800 (PST)
Message-ID: <8b84590f-037f-4320-bbb5-1570064d2530@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 18:05:59 +0800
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
Subject: Re: [PATCH] arm64: dts: qcom: glymur-crd: Use pcie-m2-e-connector for
 Wi-Fi/BT
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com>
 <8a8944b0-c651-45dd-a63c-f171970edcf5@oss.qualcomm.com>
Content-Language: en-US
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
In-Reply-To: <8a8944b0-c651-45dd-a63c-f171970edcf5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: erZn9gKFy3bTuAOh6XYwTazrz4CV4PNb
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b19280e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=qkkIkbpcUO1qd_x5zF8A:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfX0HZITzX+ynF2
 qua8qeGKh92tHPuo+lTkYukKqj5EhebLmskB0Xr8h1ZGt+Kf0aVExLMz4pJbhaqHCQJJTiI95kD
 AXxdlK7/ogQ7BHASivAtIzJ5lgGPG0bgvMRFT7WqvQnuRAtjCOCdehUKYJZ80NOUHb8rrFeRMKz
 sdJso+hH9BLvjPjU6q2i4YBUz29xTCdO4CDfljTeyZV+ixr8L/NbxqSx85HProuYeJo9ZiZLXDZ
 qXvnRttOygLJx5cZ4WYAmSO7AFUPVp49IgaNtZG5Hc99yYFVybzc+/I66rOpLvTEncGijb6TmXA
 QJmTp96mZ3uZ9kQjRnsiJ6Qbp2oHn8nARLz2rVxmvqlIrALZ73n0YQmKeJurCplcRBE1nTerRzP
 Iq+vP5KfV2aAdvQdT92hPpMfYN+I8vpJ+qMgeET94dW57VLjV7v8mCkASAig9+fRlezuC2IuXUU
 lcvZEvAg3LKqz46OhSg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfX2bxX9kbRb7bw
 yMFUNJQ331HFDW1vs2de+mYts1mEHbJMwOiFK31Wtbf2iRVSawP/cJWlGI3EWanSa6f1vLkFZEf
 5ed6o4n0VZ5tco8cbH2xcnvXtEEsaZ0=
X-Proofpoint-GUID: erZn9gKFy3bTuAOh6XYwTazrz4CV4PNb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090037

On 12/9/2026 6:00 PM, Konrad Dybcio wrote:
>> diff --git a/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi b/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi
>> new file mode 100644
>> index 000000000000..f1a689761993
>> --- /dev/null
>> +++ b/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi
>> @@ -0,0 +1,75 @@
>> +// SPDX-License-Identifier: BSD-3-Clause
>> +/*
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +
>> +/*
>> + * Glymur CRD and most of its derived boards attach Wi-Fi/BT through an M.2
>> + * Key E slot. Switch the DT configuration from the fixed "qcom,wcn*-pmu" to
>> + * the dedicated "pcie-m2-e-connector". Include this file if more types of
>> + * M.2 cards may be attached.
> I see why you'd want to do this, but let's just contain this to the
> CRD DTSI, as deleting and rewriting nodes like this is very fragile
> and the savings aren't great

will do it in v2.
thank you for code review.
