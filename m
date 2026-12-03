Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297859;
	b=l3KnK993FXZ0xTbkZOtcRQEroWyfWfk5XMUKafk7Gkgkvh8Y8uC33x2/NwApjqk95lBn
	 EXBmChBZ0kH9M281fvP7z4C7qrsNb4u3pC1X2o3z7hooQq070jCipUXfPGZo7khhAO/oD
	 xroHVM4WT14lCzDsJ/ets9+QfFz/ootxS2h3nI6k7USKdYyYaFzazcEC1WYebB5m2beAj
	 B7twTBnKZj+OekyChl+nU63Lw3x2z73yX7ENVy4BBdKRIOMA7oKzATE/9ZZh4FXRt6jsD
	 LtxXb1HCUkBMFvWhVRwRV79gEb4aprJW/5LMig4BybIiYF+nlYyRRJcY0mlm4Q+49cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297859;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mut2/09RnXhWJwbgkfpUARx4DOSnM5T9jOhg/amhs3E=;
	b=dKq0bysEFggRYfsUReWSvO5GJw1a55FFRRudGrZyud1A6C3CTJ8P+E8Tc/dG5dOwbcow
	 9gPthNUYkXNmXw0IWeC6aOvSEAUN/dks/l6B97a6+cqGFf5H1gI3vRJhPlxWqcWK6zUG/
	 vk6KLe9WiesQYAqMGcDgBHKiS0TAwLjX7Pp3oA1Vh+FGq4xVbR1wOuo0uVNfkWZkK+ovF
	 VYbWFBRHcMhIP8hz5ezqpi9guWo1X2bZwm4AdaXaxfhNlZ1gtiVoOxg3eA9r1UuCVyjVm
	 Oi8YXZ4c3KaNY3yGWCfS4yEWqNe4ejt5f+Upk90o6OLYGCIl5tZSiXZZzT1/gEgmwnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tc5pSkpN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PTenVuOj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E6A2606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 11:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E6A2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tc5pSkpN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PTenVuOj
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGFaM3707394
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 11:37:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mut2/09RnXhWJwbgkfpUARx4DOSnM5T9jOhg/amhs3E=; b=Tc5pSkpNkFxjZNeo
	KxObxBiMVVUxIqoS/unPI3Q20unlSy/j1nKDvTQmKQUYilqr2Rc7Xl+jIArBE8Ce
	xnMQZRYqFaaw3pnQEYIWPxL7N0EULeKylL9HPBr1jizQbUQOExkJMsrOej0ElA4y
	HYdccDvNQ5MlxFRGN8ontM1gOXObX7HvGaOBAL6461XojvqAwACvjn06SOutxsQo
	dW61oNdk9/MvclDPzrebJceEOzgIKPFz7Zqm0lIKWTh361s1AinfCuQFJtgNya3j
	XAYSfc66bhzHTS9jtTzzt/ZzvAmVr7YaivAko9ySjkwO3SofNdKwzWMTfJx1OP4S
	RxPw8A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5rm4g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 11:37:37 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-530cd3dff25so32014181cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 03:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796297856; x=1796902656; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mut2/09RnXhWJwbgkfpUARx4DOSnM5T9jOhg/amhs3E=;
        b=PTenVuOjCITnzpB3eFDWSbAwcP6mTWLUFMaPRft8OX+MU0NfH41c1VDwWDRiW6yqCf
         x+Dekh9oW8k2YI4ZI1eY8bVUZkdc6ZKGPGPnmG5E2HWlzW17vJo4rq0n39kik4G+Mnf9
         zzMF79Y5hFuhh0nQ8bujLcu2rwMhBMHAnjaDs1mOmSI2F5jngltyLroNGyTdAolyDU9m
         O+0O8lkab8VXAwXZtDPOS4VhaJTZYXAxex0JiQcwGIC4n1eggZX6v0L06jd2Psc8zd4B
         QtCYRk1OXNy+JrRgwHgSCqH4qmw4IpSIPaxkdKCWMbSKqBycUEvrr2k+mTrOWPXFDkLm
         48uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297856; x=1796902656;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mut2/09RnXhWJwbgkfpUARx4DOSnM5T9jOhg/amhs3E=;
        b=JXm/6guUfkibtd1m5aOXamGRfh/gNCk0m8RwAq1SYRxvjhEsKQ0cpkuxM8x/Kmt/kK
         MsuNtvhj7/2+WYXdnKegmu/3kCEp0duE5Lf/EzdCZifmXfDSWtp1+AwAG8jis9lfnznL
         RnIKsH2LENq8NLVL2szoCNWHHRKKh9u+bwI1vm1B0KzocT+NHJyNlTeSKOh3zFuHcbYM
         0QieNxToZCjKmYjzH+SJVf9RKjY49H174OiL02/CtWgHU0Msk4T82vKgk5jhLQnqZDn3
         afdhvEDJX4tKCXuvlc/p6/PH1OlRtWxFxzu0s5NmUv2OA9+6JoGXO6jBFWObnt5tTtYE
         MewQ==
X-Gm-Message-State: APuU4Z8dZbllyUlK0M3XOjPMXSsJTj0wiLjq53bHU42J7FLzF11F0990
	ATTh7Lb5Y59f6orxZS+qAFSCwhqxHB+Vg5ZmO/83S0bNIC2CbdkMMXEsOJ4R5mxyTMCqRjSeQZq
	UTWrqH4CCSdimpDstyW8ItXZSc0v3DC9A87F1iJ0IbZtqCNjWBY4TDdONZgA13BNafzUBTfXNFZ
	aG
X-Gm-Gg: AZFdTZciLuXE1lXSH7ZK+dqCPLwdFCP174G6gpYB7aZx5v3wpCPytxpasPyNVGiDWIU
	/MFG5QODUG8TQzAHnKRGlD4XnAQEn/vyNKxzOhrNuqxptCUf3Xfm4s+u6asKvOUk4v1inpOzLW/
	x1i+mghBWnl3vSSKg07iaOf+9IfrwWyfvBzoo2wXQ1JEyK8LvE/HiehvoB59RwcGQhoyN0NL9V/
	XFcd+bMxMzrO9Gl7YYioT0gfqtUuFmaEuzD+5bvKm86rhIolRa92p3+YArd9X8CwAfWYD9H/Hzo
	8I+vHVKk2uOByg2TPWKlopWls/nY1Ob6PoievkcshD3WtD00vR0KsC9vCZehfRNyyQ23mX3lGGY
	hVnNrghRvbTKwJ7x9Xn9TWWQS0GkIG0285J0bMqwEU74UutWMul+iifC0lqewKcyPuoFxkQ==
X-Received: by 2002:a05:622a:6f1c:10b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e2a7af03emr18160781cf.1.1796297856652;
        Thu, 03 Dec 2026 03:37:36 -0800 (PST)
X-Received: by 2002:a05:622a:6f1c:10b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e2a7af03emr18160551cf.1.1796297856203;
        Thu, 03 Dec 2026 03:37:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc6192392fsm1687398a12.15.2026.12.03.03.37.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 03:37:35 -0800 (PST)
Message-ID: <4872de51-e4dd-4024-8abb-1aef7694d88d@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:37:33 +0100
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
Subject: Re: [PATCH v2 1/2] mailbox: Add mbox_request_channel_optional()
To: arapaille@atlr-engineering.com, Jassi Brar <jassisinghbrar@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Luca Weiss <luca@lucaweiss.eu>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261203-smsm-null-mbox-v2-0-b4b6e224b127@atlr-engineering.com>
 <20261203-smsm-null-mbox-v2-1-b4b6e224b127@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-smsm-null-mbox-v2-1-b4b6e224b127@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: HWZ3z-j9LNek03sk0Cc1H2WUP_RyBgjj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX/qXmvqFZDzXi
 kCPof/kI8HS0BXjxc3cRg7sg1pzC/Edflvbg5OpP7gvDmqRlwUKp+unxqberPL1l/dZ4+J1eHN+
 m+HKPE0QEh8iPzsnhmifjY9hfjWC5HxVMvlLK2SiTd6KkH0i/71Xsmi4KN2iGLItYsqR0hIjoGi
 qOu6WVmPTL4Ni89hvKOXVe7M2Ky+wH5AFK/x8LG3+NCBUfpyCP2y2WZ/1izzM5krEwNzI+lDquF
 czwssCASLbf8U/j8vLaIM5d1tBNvFZG4D5Nyyk8HWzE37larhVv+PRcO0PiY5BVbXzIdH280+L6
 xpsnEMueX97ozT0d9PW9hbXvSBatTBgHm0GhYgOMr/xQAavW1ObzU89K6xGZNqGrdc7dwLUXMc2
 GnjAgy2mJaGcjKky5+OWe02mwMKXuUii2Ekw+KDi2Aloe2J1KDyunoA0TdJEpBHkJyMgPaTsrkU
 sww/voenZ+Gl+tsjQGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX7exTy5VI17jc
 eiLpiWgw8ssCiSCmuUX0NRa4qDRAbtDZ18NfysHx6ciSX+YFf9NBoVoUJSkFJhSupql0H6EAHnO
 Itv4QU74W+aqSyfEgORpHkd8sDHfFa0=
X-Proofpoint-ORIG-GUID: HWZ3z-j9LNek03sk0Cc1H2WUP_RyBgjj
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b115481 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=Knk3v0qlAAAA:8 a=EUspDBNiAAAA:8 a=0SVXWF1qVezZXycbBAoA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030046

On 12/3/26 11:57 AM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> Some clients have mailboxes for only some of their 'mboxes' indexes and
> fall back to another doorbell for the rest. mbox_request_channel() logs
> an error for each missing or empty entry before the client can fall back.
> 
> Add an _optional variant that returns NULL for such an entry, like the
> other *_get_optional() helpers.
> 
> Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
