Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244148;
	b=B7gdvEc0EBEabEpFnUqOyRCYea2baTVU2IlyMdWl2hwHLRbH1itfO2UMw3l8sFYVV39w
	 C+0a4jly4eE9RdkzDZfNY4RQCZAjZSOcMcIbqUbFi440NLpyZyJnYoUKxO8Jotkci6jdn
	 SiuPhx5yH7xoh39AJ20LmaEe0dwswJg55at4f5u0OKMidc9Sgm+CkgNjM/6Se8/UfvjSA
	 2caDeiBn9hGNonWA5jNH9UGSR+UsgD+T4rQrAnd8Iv1ES9DZ8BksDUZSFaG18JClT+NVx
	 jS7mxoxTjyJzXQzBv+Xxi7B443FP0VfiwEZvqujtgwT1leAhTnxZjHZkMbdjp8av+8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244148;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jML9VGfFOLbHUikkDVPsivO0Rh7uNeaRBuwN9kkSpqk=;
	b=dKHJIybP5YUFTsztCf6JbXKNF/s5hBJBPjB9AZkIw9LVUDkuVfndSpblQkcoVNWrRVJi
	 hA2xAFMosRPCcFSJGUYHO+Pkf3NzvdCeVDvnTAMWQQuIY0l76h71SFR8fteoOr80r/KoK
	 OC6Gyg5VKvL0o9fQ9OlliSqyJb25H1RGsekaASemXplI6BzwikCrPNUayFNHFlLSinPRo
	 4SXXNMiSXrEgRi44BSecNdDx+bB257dbpc8shWxPdOYj+9LOOmE4VfHTQ2giDRt/ny6Ui
	 K7293dZQZS4PLptPBiVSDJcVbMp3gviayKieGEz8QDTTz434ldnRH5GF90h77dZji5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g3pNoBol;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VYHlcEUT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E179A606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E179A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g3pNoBol;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VYHlcEUT
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8Q78F410390
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:29:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jML9VGfFOLbHUikkDVPsivO0Rh7uNeaRBuwN9kkSpqk=; b=g3pNoBol9lKQhmZJ
	MMr7NLYiUZQUBJTP0n9wTu2YJGm18p/Bh3ABf5cvl/bFnnhrjdjZMfDn+IYK8DHS
	c/LfSTK+LLZTlTHxlm+zQMjbsJ/CjJ0fW7kSyeHWNTpatk6YLhVsRDR2uI0wCH3x
	LBL++YXnZ3uS3ht+oPPpCmJfW3GyWmUlfUIWsdpzCZTY4um/DEeluxw4XdOkjVLm
	HZxUCsTEJ6Pd1X7jFOC9zYvlzO/9hhEUxU+BbUZOhc1a3V+fxLHsrbmHrwiTceRd
	A60Eg+s/JoylZDdRFP3w/qjT282+Qisp/7SyMp8LIb8Jatn2lDd1q1Bz+g6C3BLk
	X6SxIg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpgetd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:29:05 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e7c8ba388so11040191cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797244145; x=1797848945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jML9VGfFOLbHUikkDVPsivO0Rh7uNeaRBuwN9kkSpqk=;
        b=VYHlcEUT5ruYAKP6jfN8MUevSeegDR8OKZMzSZ8uiyrnJYTBzbcR8S5+gjwIcN/bQc
         /OqvA+J40VQ1ezoOsri0rADPiENy+1dXz1v8RYqnXp8Qo6RYMNHw6/8wemsp3xVLETed
         R/Wt7Q5n08+Q0czpLeooKMj366S0/2uCkUZWp4StsrnrIX3WykaWvZrgMEWv9Ea4CwYM
         mfevQSBOmF0yzMFQtrbtW3JgxYFJR08hfXNIe4QwUICmKVOrs+dT3jOyPpXpmGIeB1CM
         d28210X69nQ3UlW5CEyRLBymfehcds4ERy8h6MRip5Q6w+c9Kol1VL8lHZgehe+EJdCN
         koHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244145; x=1797848945;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jML9VGfFOLbHUikkDVPsivO0Rh7uNeaRBuwN9kkSpqk=;
        b=SgiqYfbHh2GaCzVhe5EDWPvcPM6rea2ILRFsQSOviwq2xcJ5cHxIaBAVl2FhuwA94I
         dMoeRAbxzmnoG9JzUz7kClvoPb+EOTnUlRfbRqZP1Npn6pvVrvd3+hQdyA2cU5wuQG/J
         lTwwKDmfrwkIKxE8s7xMe50Rh9Fthany2L+hQ5Ekj8moVyLUklzH0rOt2t2JsUVlSS9C
         dPfanoJOiLdECzt4vEiPrCYnzEQ7QfhmzArJYpUMzN9PvUB2TdHXfHyqirXm+WzaMKzo
         RKcw57FwBJp2GSfVDpBXsjzXu/umCjX52Kxphzj+FXpL38U0Ayhlh6uWB8MI7emIr+a3
         pS4w==
X-Forwarded-Encrypted: i=1; AL+hErFowbLWX3So0LWw0+5p4VsoBNnXDILh7NpWsnw4KBUsZnXXsAbqbs2Bju5BgDN1iTnrQsp/gNJxRLvme/Hh@vger.kernel.org
X-Gm-Message-State: APuU4Z/Cu4TgYTKoPr1pJU3wDhjDX5IC9PEGxlU8ofl7YWk3txvkh94q
	dZSdpxAknYjyjwB337L1WZ3rueauqYWGPUWdtkDinIhIqqMJNHTBFxEgTEYMFA7ac0Bq38vN7c0
	Kk2Y3EVqkQdhz40WkDOcJDCjyZXyjerdtPe7CpjBYtvJEthE6tK6FnnvVyCclAeFS+llI
X-Gm-Gg: AZFdTZdcr3jTWCQXZf+gHF/1bOc8I1Y62y459fM9ITysHXC4qEBDavfiCIqT5pdcSQ0
	0GobCIcOvmrq0x7C2uxojAb4zn3f+DS9MnpcIKjGEBgKimot1Tvl5ThRhDm9mwrt4AEBkZn8uHP
	YXqexLM50eVemgmMUio+8E+FukbbOG746hspAl6ivILHbQpGnJdPkZCrOtQ6dUmiRsigByjFyZQ
	azqMrEYkNiQFTD+kyA5u0E4fYkz8d7L5girGWPlZEevQrCxqvcjAfuOHfCcbFOAF23UigC5XOFz
	f4hpgWwFcNTIDsR+UvJAWR44SEnuBDYcaaJgNcvCxtX7cq2dnrDrIWMqTYigsPc2p4X6RLqlDTG
	TV0iD9jBOk4SAcKeeUvRFIJiG7SlLdfqQXcKOtDA5L9pcZmdvTawPw9akPScBE/Gwv1bHQ1U=
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr197006871cf.0.1797244145105;
        Mon, 14 Dec 2026 02:29:05 -0800 (PST)
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr197006491cf.0.1797244144687;
        Mon, 14 Dec 2026 02:29:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601681515sm162384266b.10.2026.12.14.02.29.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:29:04 -0800 (PST)
Message-ID: <a533fe7f-0c16-4493-ab6b-344f7b4a50be@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:29:02 +0100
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
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: Add Razer Edge Wi-Fi
To: me@fromdisposition.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207-razer-edge-v2-0-f45990f9d4f9@fromdisposition.org>
 <20261207-razer-edge-v2-4-f45990f9d4f9@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-razer-edge-v2-4-f45990f9d4f9@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfXx1pceDpGxfd8
 6IT+MLpLSNaSi+aaFV4xrCUKlBEVVKbuhRbuE4Q9o6THNzSprkqFCFKyq3FIXKqt9hcfTFSEAFI
 IHL/KzgzJLaKgRrZab4crHeBvyFU9BFvpcxqR2D+Z7+kTLzAdPinYVQ9llZk93OsowHmvp91+8G
 XpJY9xe2xGKPbOHYzdeSkfy2/QOq2DVpq8QZr+Z7DHDjJxNtBPhm8XueOlA7x75UHd1AW3y70ND
 OIxvkpJoNnvsC4bRbM9LPYbQ4O5aT/UmGzeqMX8T9vFiDXiSjrfUkIvHvl7YgYI0SbucXsqTURN
 umRQk8BKBTtvxFQUxC8n1aOJ5eU//X1KJw32/K8n3epJPtfYF19h5n3mjGyTfG556pS0Jg90xsD
 9uwcE9IQtdoHIzqhzN4KpjV5d6/0Y+nUGyUpiB9y5uDtt0yDCFBm7hAw12qTXwkAXiPFMLK2GOg
 /STzk3/qx+bNxkV8MOA==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1fc4f1 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=Tt5JBQAfAAAA:8 a=EUspDBNiAAAA:8 a=jTPh-tEl6ofEGjcJrwIA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=kpHMOrJS8sLNr5ru0mYA:22
X-Proofpoint-ORIG-GUID: f6Ppx4WeiIVBb7LYiiOlqqDoCZnbc9nS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX5gcaxWw8H0Fc
 scnqCLv14ckmp7MLU1wE1rfr/bWBmBtfM46vwBTdipUSAXFFdxny5vJtfC41MJbZu+uWgsQ7otq
 NI3AU0/eDagzkNfYkupPoMjBQ4xwJSM=
X-Proofpoint-GUID: f6Ppx4WeiIVBb7LYiiOlqqDoCZnbc9nS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140041

On 12/8/26 12:34 AM, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>
> 
> The Wi-Fi model of the Razer Edge (RZ45-0461) is built on the PCB of the
> 5G model. It has no 5G module, no M.2 socket for it and no cellular
> antennas; everything else is the same, so its devicetree is the common
> part alone.
> 
> Signed-off-by: Demeter Barna <me@fromdisposition.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
