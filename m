Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908647;
	b=hwemQQhYAtRMIx3OEiH8Q0xREaGu1De4/bI2rKCN+kAJ0BhCivgiUDAliijYmgyGHldj
	 YyvYlauiPOFq32TvCgMdKIVEQAWvcfk08B5+spSFcwmWvYhlrYAu8f1X1yw0OiU7PteU+
	 f0li9acitWpTp9TITSaZ/nJixUsm5BtiMl+XSMAQOsVohJ/WPTU7M9Ud/9E1RtA2Kh9rH
	 QdajujyoRaleIIGOjT8LLhuZz8nXiYgpxKmSVtHBekdkA2kFE28HmoFqadfYjieu0zdnQ
	 yYKKN6sz5PqFv0X1flPbupGSkg3OQ2Fue5D8FEuBzeiNiiJqo4/4JPNGRmdw6tiVzKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908647;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GvbcVZa8FWyHrl82Ll9okasvxspL/8MPm55t9xsv+P0=;
	b=f+1bn3+FV5Irq/WY0GFhuSUll8LSiP7cBnzejrmWZMi2T3465u4DHx1LMY9rwGRHKGhu
	 vdfw0uSLAkijNi026MWD97hJY0mh0yJ5e5dPF83fEBOZ1lL19hbj+AunOg8E4nLJp9zR9
	 J8/Q1VXpwJC4wEfcm2+K3fiKUpK/AOPPTjv/3MUe7d6DP6Yi6AaVJmqtnZYev6TPTlYkY
	 qBW4FXV2J8jScvwOO+HV0Kjv9xaH8qDRhfuYdrEk8Gt6T8r89MEa26p4jIJGxtBu+8tNI
	 sZNBUFoqNULavgSHRleGZmfpVWQEeH7Kl/otUaWa8Ho23e5G/Om5vFU7pQA2z1oo4rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G+lfJwvy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0MUGYBa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F89606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G+lfJwvy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0MUGYBa
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAANGXH2396914
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:17:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GvbcVZa8FWyHrl82Ll9okasvxspL/8MPm55t9xsv+P0=; b=G+lfJwvyTY1SG7Gy
	FXMs7TIU4jR+k3DppHCB/BH/W0S+qb4AOSB1O9MHeqzewBxtDEuC/dbotWut+xKl
	+1C8fzhq7A22SH3SH/1xu1d/twiKw43tTrfdocctl/f1ITwKq3JNJJB0LQeQWTJ+
	/P3CZvTAlG8zwsTZMrcg9vtPkz8VJRhY2YAr4klFxgxUABbciuSMH8WSiG2q+SnI
	5eaOXGbIR7oyavhKKlOnhmjRhlFbxQCYUN8vAZKXzenpb8MxF5cpoRLEaF9dPB5a
	tTnFV+kMgjzVi/QZTNCfGHWnMs8QqGUoKObuyciiAXN8ImCY3db7lFaBZF0B1E85
	KuyogA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n9u14-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:17:26 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-990758837bdso27803241.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:17:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796908645; x=1797513445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GvbcVZa8FWyHrl82Ll9okasvxspL/8MPm55t9xsv+P0=;
        b=h0MUGYBahloGpvOBtzVArF4K8rNhovJUZkDvqEH68Snw9pix3sfo505jbbc8zESJVP
         mGPmFlByHqRmK9jARfhlaExT+JVqOz1MaTZvXyuIN+cHd8n6cTCEyl/AaNAeg15HoDWx
         s8RuFFWRbf9AGSygIBSXkoLqaVkErVmpQApYQ2r92MPFrqXzb5BtJy+1dsJlaCv9TqCP
         nPrtwREuJtPePpB1lUGjMfIxSOPYp92i+XZ45LKZ8hm7RP31tFlb7oSBrw+1YCvHxO99
         r5oIFKmUY4yZQVHplXHkaHj6pgLoj4x6zX3tAjhcz25AUwI5HLPJIt0qgtss0f+sen54
         QSLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908645; x=1797513445;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GvbcVZa8FWyHrl82Ll9okasvxspL/8MPm55t9xsv+P0=;
        b=1HQt/n6Q0yH05xWzoujNHb0Wl118WVWkMoE/+7tmW62fVGm2ya31k2uI+bIT9tP590
         WBBh4Z+66kSkp/izsVb4ImoBlaLTp2/MtG+Wc/q5W3OqJKKkKravo6vvZ6rzM/bzG4Au
         OQvts/IIGrbs0hJmgizsIQ1lU92XJoh0VfiA8i5aDy6n5l3TmMoHYN3HXqcmCcxDQBgb
         v5Hs1frR7CmYvUjYvVqNTM/DvDU9vdynOYpMnC1ZWK31RioZpB6ztQu+wiOTGgFF33rv
         1fCj5GyKJV2pY1n4KSjbZ9/ph2NMNCY589e2+F16Bs7VEsvRifJoj4avGP42gG2TCBQ/
         4bMA==
X-Forwarded-Encrypted: i=1; AL+hErFiZnXawe9W79y5JE2CSKn7rS11oSGPKc7eDFxWxfiJI9zjSYkZTpvPwe1yUEEcGrKL2NKPJNnxCeMMy9/Q@vger.kernel.org
X-Gm-Message-State: AB4q+uGEx6p6Dcxoir/vXZnvvx0QaLqb9cD1B84nLjVgbneyHvJsryty
	5fMBBKECeulFIf0Zn2P+JSwvY7qWN0e+ZqqJuJnOnZq1+JojFZ+St5fvJZeyKlkXUN5M+nPSKMF
	gad3thDKbax9RKo5NPJZJYU+G1x538TV6AYgOvVR+1wWE5j2MNqB6IhMuYTKD2NOkxDM3
X-Gm-Gg: AZFdTZcoGdkNJtqvy2DPqQ25s1lDoXq1L5Kk23c5LsiN2Hb1T7/sF5FyxuL3F7d8Ox4
	qw1z0vaYm6wLRT2LLRNzdyM1ixVbPiLljSHyaUZ0JWwiD98XFYpSvKeK4T67KQIEI4afbAL7C/n
	JvocZ5PIMryAHrQpPsZU7crcucy6jZolFDlyrGpQ3jgPxTyT04knMSLGeG0pQNGdW8V/0CrwErx
	vjQKVxZ0RaZM2M42CKf/REO4wS4A9uPsRTPQU/IhY5urVib5VtvG9hEjb2njH020DmAvE0Ntrvk
	2ncRGbUa3JSqblYigYrva2zlvb0+EQXiISonYwjVUeazuCuYt9IGcG2cNF87ltRh5Ta+JrrtmVg
	xCscIAkx1fbNI+DlAPTLVJhIpP0EmVCTmQrTBR1sXcXK3/5MkkHJ5QLSpc4rXnj6DEIDKiuE=
X-Received: by 2002:a05:6122:362a:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f056532cefmr2849307e0c.0.1796908645035;
        Thu, 10 Dec 2026 05:17:25 -0800 (PST)
X-Received: by 2002:a05:6122:362a:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f056532cefmr2849265e0c.0.1796908644493;
        Thu, 10 Dec 2026 05:17:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc8c35sm189177066b.27.2026.12.10.05.17.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 05:17:23 -0800 (PST)
Message-ID: <b547be19-a84e-4890-b5a2-647e7b997a0e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:17:21 +0100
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
Subject: Re: [PATCH v2 1/2] clk: qcom: kpss-xcc: Fix potential use-after-free
 on unbind
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, andersson@kernel.org,
        sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
        ansuelsmth@gmail.com, quic_srichara@quicinc.com
Cc: abelvesa@kernel.org, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org
References: <20261210130842.210774-1-liguangshuo@mail.sdu.edu.cn>
 <20261210130842.210774-2-liguangshuo@mail.sdu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210130842.210774-2-liguangshuo@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfXwx4hzBh1ygKe
 O9cv7qduliS26+Fa0aRhUhtpKhycKJiqehHc2q1kmz2qs7Zwt8zof9YC3Xbpw+vdD83yYU8tLfc
 UIw1O2O7I4WUYxmjp0VSViaCqmpmBB8AhQl6Jr/SQLwfYv/QBAd79tAxbE9KStDeMAa9AivmuWO
 +D54TuA9R3N2q0dqgJJSKyTKv5TN51upgQqHoUha2NN3Z3aIje54F5M0vCU+i0iaFQ4JTBbqvju
 JfdpTBJ4BQMFknpy21uBwXjOW7xx2wIguNIjOdiAWtETaVX6VX+dao2bseGJGAl1QxMjnItaAq8
 HUSjWzAjug/9XHI12x8FuXRMt51rvhTWK7SSa42ChSpc0N80dcFlvKcr8lty7/3u6sRtQqS+Nou
 ZenuJF2CCEHH9mfXEVQErFwztPQGE7biy3IN5OYVqvNN0v/wr0/jp588uPsEfh9/7gLABk9PPBF
 MBToWnQyjW5VBLxbGXA==
X-Proofpoint-ORIG-GUID: TIv0N8ojqsJKUAyiXVEymdKNg1QZMpCd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfXx2CnP/MvHaDF
 vG4YgYfwSi8TSA+RMY3fWtP4Eg/cITY7BdQjpdA6JYysRYoSwKhYC8D6lCqyGf77y19Zf1i7KPq
 ljhStValeHmcc/tZfUnv9LQ1UQ3golc=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1aa666 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Majv_eK08wIjgzjlVJMA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: TIv0N8ojqsJKUAyiXVEymdKNg1QZMpCd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100052

On 12/10/26 2:08 PM, Guangshuo Li wrote:
> The OF clock provider remains registered after devres releases the mux
> clock. A later lookup can return the freed clk_hw.
> 
> Use devm_of_clk_add_hw_provider() to remove the provider before
> unregistering the mux.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 09be1a39e685 ("clk: qcom: kpss-xcc: register it as clk provider")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
