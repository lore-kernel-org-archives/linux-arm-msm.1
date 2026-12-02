Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205344;
	b=eG82c6acf4a/rqSQ5lOGv5wFAM83pQh4yi3WDVl7gvgqzXd4xv/KLmVxJtq/sDHJoQEy
	 fWRvyQlJ1MUE0HioqvhF/nb+kW8TThmWeSPAr6M/Tw8SesZIhHtsyolV2CIAEM8HHBsmx
	 Nmp9DomvfXndAozgAhLP8W4gWjDvNBBMAb6mpnNlRjWiTrXAK0Z9lfqlLMpsg1ifStj/T
	 SdAEs/oykqOjthGyi9//cagS+w7XXpoPG2lxSiyMjn5PwUvRBEpFF/J/Kg05+7qixR/Bb
	 6xsav9E3mgV0dtJZhIfiN88YDA1vVdM7ycRJtOrZlSZUanjtLTu1da9crmLMdSxfQ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205344;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IZXU7nrK7Flaw1w8tnH+VtzRvtia5rg07+Jw3v2EJws=;
	b=ypSxtby3Wo5pvCGirGNJJsR+Rfeg6tFVRVpGp/VSLbP8q9BlgIwR7S8b43HUG4FZw1Oy
	 +7SpkV47B4aNrnEpyorDS6+pEzYL811TkT6b+tV/w1rXt3kSDFBLd9MIZqdnFgd5JgUTS
	 2+d7vPrlxbTNV8jd93ZcWi02TeD9AA6qDcvJKF8KqcdjoeSI8xgAO3JGPrn+ZiB67HgQx
	 vh+kiz60W6GGxZ+GDjMUkQ57YG1JyP2jD0+890PLlMFkKO6AOCAk61pqc6R6dxT2++sli
	 zseLJWOcrcojcVMWHGPo5cjYtnRclUXbhod+YiuK6mfgP6Rhz4Yqmchq+ri3IuhdIYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KtwVo+R7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JLtOZv1h;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC8E606A325
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 09:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CC8E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KtwVo+R7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JLtOZv1h
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p8KZ018820
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 09:55:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IZXU7nrK7Flaw1w8tnH+VtzRvtia5rg07+Jw3v2EJws=; b=KtwVo+R7ji5747RO
	N7la+51NWPO8Uod6nmkzRUptYmFMxP8N8qTxPkutQ/I8GFIKsLyoEN20MVl8ZkRd
	DoKqKpstg3PMR3lvyUY1YTRs0hydPpIoST2/iV1QDcrfJHK457eR4BMabMleBPKz
	Kjc1vUFwHntmovA9AzSF22Pzu5NzMmjo7eBtq8JmFjy+RVI9upO2/wdUEQ9UmlPt
	p8b8nHaCllzKhU+/JeAs5fFUsPDj3dRgdUfKrqTsXnyot1riUO8uDni9GTt9uRtk
	osS+Sxaw2SGBuqmBuYsyJcwO1mykKms5qD+pXvs5rpzNRVi6EnExb6c9SrtpkJOM
	RF1VoQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0aw24-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 09:55:43 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92108bbec59so15206016d6.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 01:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205343; x=1796810143; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IZXU7nrK7Flaw1w8tnH+VtzRvtia5rg07+Jw3v2EJws=;
        b=JLtOZv1hXxbsk9ewKqvzTjkbNc/ET4WXG74a3Jaf1TsWja3/5dJFxuipZIjaRXwvoD
         Ql7dlffm3qqp0p63kXLs4/w5BwMYaxvhEuAYpBxu4fCX/l0911Yz4Pod6AvsFb0vfnyO
         Fb9HPBdA4dhZb+FK53SxJScbXnPhsTnvl0eupUBf61lFYT8TeiFryS/U8Ko8n4SWRL7n
         xs+fu0iOMxbNto5TA3vMiH0aII3FE0FaGVg+nbs6IM8VVB6D+9aw2jABu3jX6fkz2KUc
         7ol3nkeflqiKcuTsY8IxCAnAn6gGa9ezGcJVwruWRbwy8HJDrV8Ftaxo+fnkkmmnUWOp
         qe4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205343; x=1796810143;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IZXU7nrK7Flaw1w8tnH+VtzRvtia5rg07+Jw3v2EJws=;
        b=dK3HLzNu+x4Qx7D8oDzKlooCRLv0UXlFW2jrTlpbG9pl0niGq7bQ5pMNOSoesnpHuq
         9Vi/lheONZtUqBkufj2LIr4x7kIMNbmTaTOI9XDqnMT9qqFgmk0zQWJpDDA7aeREBB7j
         OXGXG149MrUnD6R/BjK3CT3lpnar8QW4cbGxtCyaoqSlmGx9R3RDB9OYgTYT1XiHPca2
         McwRsFAjNpV/9CpAuJPY+0V58hEaFfE44V1NCV9qZmBmLe8U2xXp9+Jotvy0GEYoHL4f
         ghAfSmb1WQmebIyuiA+by95ZwOV+oHNnu65JPkvLaHGKjjnw/1CH5Q3AD3S+QaY+7pZS
         +rcA==
X-Gm-Message-State: APuU4Z+yKBiwHzqtAJYFk0eWcfevpPxC+jVtTIkeiYBRofj1qFGbtrzt
	Qmf5WcJGn/eogjE7oLBfO9rAEnGc+zG1QeEPyk3uOEwAX8PuRPop0EoMl7+MKTLfwdfBlpQExdD
	xH4+6xPc1X8eLAjZwK15L1LJVi3Kg/UJcSpOqVWEZzzvPhVU/V/6bZPhn1jeReiERMeyBuAfTuf
	BQ
X-Gm-Gg: AZFdTZc2KIbWkvRxhhIb1v4dJQbf4tLbzpJ2sUtFfdR7KfhYhHUxqfsGe+2PmQsy+zo
	xs5XQkbctPPuwV+7CBz3wXyhnu7888gCTHtcUHWtOXBKCwqtanr3VT0XupoKwknkXSQVhnfGZrS
	b7d4DNDBQMbi5Wj2ROB1MdbZTku76fczjN1af5wmKDn9wVZCxBKmTrX2TWsd65+5Ua7PYaVY94e
	dOFvQ7gBjs0gg2S++ZTW5eTDZXtZ6euLE564l+7i0Pq6g53MHMy/qYoX4icKWuIGUqlCylcP3cM
	qaB6MZuRhSFqJiC8rQbpvF/ra9ftEk8RmGZz9DGA7ZjzdCn9oO5UOaihsDJ78B2J9s+d4s6SbP2
	oPeE+Jtk7S2eAKWUhrkLygs5BxXVC8lObt4DQPKymxbwiyKqD95HDarYqza1Qg9pNKpVaKg==
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr589674916d6.1.1796205342472;
        Wed, 02 Dec 2026 01:55:42 -0800 (PST)
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr589674476d6.1.1796205341969;
        Wed, 02 Dec 2026 01:55:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae679e3sm1341791766b.22.2026.12.02.01.55.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:55:41 -0800 (PST)
Message-ID: <79588f4c-a1d2-4fe0-8c1e-19a059368051@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:55:39 +0100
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
Subject: Re: [PATCH v3 1/3] arm64: dts: qcom: hamoa-iot-som: Add pm8010 camera
 PMIC regulators
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bryan O'Donoghue <bod@kernel.org>,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
References: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
 <20261201-hamoa_evk-v3-1-d3dba76b3267@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-hamoa_evk-v3-1-d3dba76b3267@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXwoQXVxlls0QI
 mU45wEMH4SKhAbu4vNxP59ACZcbFUP2sA/Laa920fgVy3NWvKddeiBuf+5vfRmldemxLAhBXEL7
 /r4G9ei6HLRbI7EC029mgb0U5Su5z3M9YEdCBObN8h32MfUCk2k9OjPzfUWBBn7puzFsA2b8cVU
 Mup/AS5BnrzjMvnZGEviZznq4Lp0HTgGXfeWKkISt2tH2Y/6Gwjknt8PbN0yfshFCinypddmFZb
 ObxKWSKkK3WmYv0zecF3SFaV/+UegwhOiRbN7zayCJjdh0vqvGlEn9MO3X3L03XMFkeOnsF7uE7
 zNgjN/vaNGKxZr072VfNOevwKXVMmXLQp5snbNeo2LqVMNjMmPKnK67PvZOMM8F+FGqaQNYGJnL
 RRrHGjlV7XxzAtNS9+2DyMGzGPhf/Acs6etYHeA+1XGm3SNE7UzeZ0W5DSZbAMietWnaQT6IXnT
 O+DMKg33VeCzM0r95sQ==
X-Proofpoint-GUID: ruJUGf4oD66xQHH82jtiziaVX4QV2K7x
X-Proofpoint-ORIG-GUID: ruJUGf4oD66xQHH82jtiziaVX4QV2K7x
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0feb1f cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=q0w6nr8lbvhb3H5qoIUA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXzwLD+tq02dCR
 pHElDBgIiO582DHLF57y3fiy8ZpnmmR5+kwrxCTn4+oDe04lOK2lEYfHvExMEBDwWJrfaOFcxzT
 mBySpfjXmkxfN9GbusH03e7JNvr7P5s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

On 12/1/26 4:26 AM, Wenmeng Liu wrote:
> From: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
> 
> Add the PM8010 PMIC providing the following voltage rails:
> 
> - vreg_l1m_1p1 @ 1v1 camera core (DVDD)
> - vreg_l2m_1p15 @ 1v15 camera core (DVDD)
> - vreg_l3m_1p8 @ 1v8 camera analog/IO (AVDD2, DOVDD)
> - vreg_l4m_1p8 @ 1v8 camera IO (DOVDD)
> - vreg_l5m_3p0 @ 3v0 camera VCM
> - vreg_l6m_1p8 @ 1v8 camera analog (AVDD2)
> - vreg_l7m_2p9 @ 2v9 camera analog (AVDD)
> 
> Signed-off-by: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
