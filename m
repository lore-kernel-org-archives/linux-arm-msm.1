Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504452;
	b=KGjenJIzk72+nkvptoKFTEGjvtZWrWFh3BYWRtIx6keVRcZzFLwiYRImPwqiuuFUov+m
	 kPAlyZwgR/UimY5C/ayTomtYjuyCcanFgZnbYMiKLsB9ukntjg6JbwMtyCxa4apC0y0fT
	 RMgpuoJ0JUKn6ZJqftMPQr+QbZ4d58Y/01C8uxsSDFePzDkgBwVB/oUT38TIRM/g7zsxd
	 hK7fvAD3ZvUACxTrnfFDge9TYBnI3dG9oBBxQeVES8PRmR3vCe8E67RXpFBKD88SnPilO
	 OGT8N0oySJDpfH6kixTUB/ahVn/zBzaYKWi0lF7qQjq2U0LAkoCWQKAnBE0mUSBY7cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9auD8dldNEMqY6EjguvhJjUly8fakTzlYEzCL8SuVRw=;
	b=pWkQKXekUx+f1s99Qyc4KVpTixnbdjG+xGXSCU/8LJgkiVDGj0m+MUvsoJnSRGorPium
	 VuzYg2FTAMKm7gcwHeSBSZ+/u8mWJpkzW2lTfkZvvmHkG244F+Rr8bbHWQNgeE8qHC9F2
	 6Mn39WkbzOdPKdnQ89p05Su1c3CkMou1XRgRlGbYwz1MlkqMovZccS8v57oXIzRiGCLSA
	 s3XM9abXGjd4IZWRGvOqGTHXUHKIwnzEFSqvYyFrlqDniegzJubJd8iLfZDxseI3+9v/5
	 rOtBV18ADiTfjqGczI6HOvQ75H85OKJaxmtOpIYkSiPpYM9qfhCv9EHB3vCnuJ5Q9rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cm2FBL84;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=huO3kRim;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743B1606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 743B1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cm2FBL84;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=huO3kRim
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9AUgx1013697
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:47:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9auD8dldNEMqY6EjguvhJjUly8fakTzlYEzCL8SuVRw=; b=cm2FBL84K3362gDZ
	vxJCFimlYGb3TmHPsxa/K/ooH5ONVmBTClACPL2vIY3b1Q1JnG0Ueidt4zIHiec8
	GSIwRaRYwu1MGvyw8iXmhP3W5CDlv9GE+eQZ225Il6DEKb08SF+ykWuYS2coiySn
	39KisaKjY4E4NBALkVwoSZCmp1FUczQ05coFDtgftdzc95bPEgLl9LuAgezzHJCB
	xk4jmedM2AFteqS2sSlALKglK9w5e0hyeMwzvHOGj5TPfX5kEmYiGvrI0FAR7zi1
	XxKNnGWpoAPhfhuYQLG22VHqeYr38vu2MZh0y+3BIVNGXSeJQGM7oW7Ke59EQfFn
	Zu9hRg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegbq3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:47:31 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495e11a684so6896585a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504451; x=1798109251; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9auD8dldNEMqY6EjguvhJjUly8fakTzlYEzCL8SuVRw=;
        b=huO3kRimjSNRekWOm8aC+N/jyr/Dfs5tAzfWCtwbFB9t/mt5kqDWW9aVsyVQV+We4b
         D5L7gvL5d2txzo88IPbybv1JpkgglvpQOHrlcD99sS7PIg5lWoJXunEFUuP79CVK1L2x
         hD1aGZS/GRHigygtYeL2f9B9Y5ZcQpjRPG7FD3UfWn5fMFlFTQiWznkW7SBpI9ElN/km
         +IOaeDPgIgnd7k4/j6tTcn/24TTZfK9g1pkFAOuqIZDBFW+f4zvIiOoc/mzybSM8pbgu
         ytRey6n5YLwE3DbImVp1ip1X6K3RTwrVwrhVNsOu7ikZITckq5AeBSaYSuyMgWP3+oeQ
         H9XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504451; x=1798109251;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9auD8dldNEMqY6EjguvhJjUly8fakTzlYEzCL8SuVRw=;
        b=UE00Y1CbCfIsZT8GqzN8eAPx/bP2P/Givoaj6EfGwy7zK1A4TQrY53T6g44fEAolGN
         MMHjSsNOQTDPW5ygyDNQwSiFYlmMAvSWO9/6uGngM1C+qvWSaLc8J1hYSZ98SQAGfTzY
         cwLhZczEt+Hd2K+bXCw1jj/U4FXU4Q14OsOh+jCqDnAtlPL4oF+JYLxUNmHvZnp9hRuD
         QP/Nt9g6F1Oo0BgcWaVUCP5Ox4mzGM9DQHmZ6ds8kX3MzA/Xf75huBhpjZyANSvMGMH3
         PE7OCXEDxobbi7otGJK561fQDB2T47kxys1eHqzFhMBVuV9F+b+/AG79T1iBauIh3Pqd
         VmbQ==
X-Gm-Message-State: AB4q+uH3U8K0G/WKBvcx+7wDjMJExZsPyETm4pyErQoErn1bjgpQtpc+
	XvZ3wWz3bvwryoKyXK4B05Urr6cFIp7u41HiyP+TMSb6v/6qOdy76V9tYSFCI2zMoyKe5M+ocsg
	aaRUpIiOz7y/5ThT4eGhaX11oM2FqZJ5hQiAhDZXAyQJf/aUNB4fislGMtvy/aRaNUdgF
X-Gm-Gg: AZFdTZfycYXfS8npIjJnsJVmQiSJSWl+Q4rqCt0wBQ2E0wZEZC2tprlVzdBaGU5ztJj
	zkfja8pzCRx09AxX61P3qUbbYZaTcqifRl5ZVyx8Byo84lNZJsGJekpfDYzJmwTSb9V7C05toQc
	1LG7kKyVANQEL9PCFKRcC5JiV1eh2F1tU4Q8ieYT5mrssHl9GdVaDXRpUnkMcVOWDP0KD9EO45t
	D2F62roNoATxFabDwmWkSeNhq551kPYiQ6IP+NcDSG+lsWulwMM5AoFY9jCKn521OzxzGKqkWqq
	KeLDcrBTzdgG8R4NnNP2LcYVxcU2UeFpt8Z2WYLVkJwPz6EEOMBqUyeoyaV0qgKgUcDxWFmzaXz
	uA9jOjbFUHFbiRhJ3qJLIdTB9pTI8MyroFSf5n3If5wYdEUltJhSKJezYPhXylP5chU9gQjqxCq
	21vG6Plg==
X-Received: by 2002:a05:620a:170d:b0:94c:9538:2f0d with SMTP id af79cd13be357-94f12f86843mr288900585a.4.1797504450740;
        Thu, 17 Dec 2026 02:47:30 -0800 (PST)
X-Received: by 2002:a05:620a:170d:b0:94c:9538:2f0d with SMTP id af79cd13be357-94f12f86843mr288897385a.4.1797504450186;
        Thu, 17 Dec 2026 02:47:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046b0d9sm1722657e87.83.2026.12.17.02.47.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:47:29 -0800 (PST)
Message-ID: <5aeedff7-5ce7-4d47-b00d-712e398c1f8d@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:47:25 +0100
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
Subject: Re: [PATCH v4 08/10] arm64: dts: qcom: purwa-iot-som: Add pm8010
 camera PMIC regulators
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-8-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-8-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX7XLoHvJiVrhv
 B2BPKCmADpeJWroDMqDciZKnptvxOjYWV6X4hci4VaD6/SUX25hVMOg3BBV4thS5YUjJstdCZGS
 9/IdNdKOhTzqEbQWGjkiXMzLHg9cGxs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX36EN7usIbhg8
 EhH29UgPdpz3wEYsqDX52tqyrMS45YB6clWZZQTtzzUS9eGRWBUIRqFyTBYIgYGN9mYWO9My9yq
 jL7cxOMhbYGZtewFr2MQq/7jU8D0mx019IC+6NwrfTEjrElTu6sDAyKa10eLmqfPDnP3ZSfmhL5
 HosFIePgoBogvM9t8JaVgHGPNe7VBCLV0m91gx3ekZjvoKAkGTbNdX2PlQ3CssrCG0HKTQUMSgl
 hiuzX39l1+ZrKcZTgHCDYLgVXBuCFZGO0XJTrw/MUTK08PF2Y6ZEpQIc31YfDwfZ4I5pMiKy06x
 9FC7x7BuUghgSYKsaBheLTrbwgRLtCjzpqn+Kn/ODvJwUT6jcvfuRLdy2NSrWUijwkJ4FWrroYc
 KYKZDXU1xF388DCysqXKx78fuSgR/+rAWrK9UDbgYHd1+jX6Gn7T8BKaysy3oOENN5eLFtuV21S
 TeOqRXL6l+u3a86iLmg==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23bdc3 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=q0w6nr8lbvhb3H5qoIUA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: P-ehNyeggbPRdxku-3mKVXFwvd37mvek
X-Proofpoint-ORIG-GUID: P-ehNyeggbPRdxku-3mKVXFwvd37mvek
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 12/8/26 11:23 AM, Wenmeng Liu wrote:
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
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
