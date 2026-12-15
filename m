Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337353;
	b=vgU3P9eO7i5WQCs0GfXGtcgg0eCDSqoobm8wSdVeqAEjA01vhv5fcCpmK2KF6tl2Af0I
	 EbdxaTqOybLmppL+eWGdqLE5X3YCA8KSGqIRs9tuqcm8CK084QR6TjTYq4hiTOBG/9hXb
	 bym9Ac+0ByegQ12bZsPikwyvraG3nRwljOZwawntISKd9S/sbKvr1gkzLv8L3IU0qbWPt
	 4GD1ExheXiImGXkO4W4FLUjvnWWDyc1PxYWBTuitKyM8JGkbI2OtzG8uyegh55+vm++O6
	 Lr7wJul96W3Bb8+Runty3kjcaxcRyjqWzz6/T92+6NG8E5D6g9S/6QgBzO99XEjBjuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337353;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fwfh8LvedNNVeJb2F7mRZWvlI+c4Fn1OW6FjI3EwEww=;
	b=si6FrKyFjNlmlyC8am0AwkPhr5+JfT8ebQWWPNIXMMaBlKQIS5FP1tzuF4B0LsjzK2LV
	 bo0hYZZpwl8by50Gi47YVote29zutKZEiM1l1rl3d8Hi1nyIOE3Ol7caVcYL/Ji7e5nHo
	 UNH5U42TKAHGgj92765J+A7JjbbnS40glQwGf/42L8vA1MZbUtSxFEFp2ib6qbXrhcWJw
	 z0R1Fgq2EnLxcdAhviBMk/uLsmyR34ymnnx3xtXXBEqmLrYxgqL35U2Xy+lrcYzOyWxSV
	 wGLQ5Rg4Ze6YJc2+jfvhvrSdyggzzQwaiXsnrzNmF7yYlCuCGRnPXYsOFqtqgRZQOxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U3W+Xf06;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDVuU3O+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A934606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:22:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A934606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U3W+Xf06;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDVuU3O+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFCJ4f94164179
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:22:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fwfh8LvedNNVeJb2F7mRZWvlI+c4Fn1OW6FjI3EwEww=; b=U3W+Xf06n+YcR07W
	un2so3JAqFXtmgzUUbrzQIvdhYLdmYMShEDWB81SfrdtI0SCCx6iwhy/ToCdBlpr
	BmYfEJ1BiwfOlz9TSMCZWL7rpa84k8WzGbcuJTajF4od1sTKPB7+20p2UH49CMl1
	xE2S1Ch7oTJswt+iMV6EboIqiu9qtVikWFGc5RFdRN8L43K06n7lpUB5UJBN149h
	TGqdOVsib3cUxneg64RXMFAmIPyAbmqWyqh9QynH20/qlEM0K2YPdKR9Oo1U4Xpf
	pylwW+oDah/SS0iyVQcn8obKzZ8WyL6sHARnITK4tfujlzc2KqyQNeOkq0pPZGfI
	6nuoCg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd528wn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:22:31 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923f587d5a2so1218366d6.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337351; x=1797942151; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fwfh8LvedNNVeJb2F7mRZWvlI+c4Fn1OW6FjI3EwEww=;
        b=PDVuU3O+H1aRH49cbZNNrTnktkp3rqPFEFzZRIKy7f+7b8u/3F+CMHyA/w7yeA3JvW
         Y+xWWUxEB0I770QAjrFNmiMsRrf4xwdr5P8BJcfzWUXJfUhf9bM8MgQ9IgigxRW+r2NI
         BLhaK7T4VQ/yPaXtLUqw9xfnlfzf+l/i+ZYgkMMZ6TuRj1a4vNm5nO/vFqZILTozxwOx
         TlXv+x/tlrGOsWLkvA2XJgUe4tmZVT5n+6FzVDFaqTWUHTEelxQgY8G7Sr5yofdTer5u
         KCJpJ+QOtHTRCHlXJ0QN/fB86kEHYT1B7LlWrqjryacqJfeWmeqv0WljRfbYWa3G0BSn
         Gj6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337351; x=1797942151;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fwfh8LvedNNVeJb2F7mRZWvlI+c4Fn1OW6FjI3EwEww=;
        b=UtLrVw2HvOWbpI7VXxYSAIyTo4lm8IOO8uErnSPU7UVJfhDvdkdf6ZhEMKzWXHVpKx
         IlChtIyYDKgD8o9V8vMG0batxX0UbvswtqalniGOhzcKrdMN20eot+cT6V2ME1UAlqms
         7N/4y4N73JmGPhHb0OTwoab9qGxWDj0hLh/a9gIUg4I8XQGRxkd6nTEsa5ygX/ebjf6a
         wVGJ5TkcFs5m2V07ymOh6xUs+QXTNh1bpUftlJLH/1kMOVEz5GYL9d2uTgcQKsfUbnr7
         sfqlhbl/y3AR5PvOXBfFsgHapeZAwFNkZvL4NvUDsZWnnUy0BJR8CU6RktyqVksKZmVG
         fkng==
X-Gm-Message-State: AB4q+uE8n8POWZ0yipGqejopTgTOW2XTLyaqvqebmrQALeHimiraGPtf
	F+ahMjicn/5V2LNFsZOIU+pMRNeZ5n+g1aUlH0n+l4HXE0emXVk2KY44Msr8ZFQohCYjxA8XEBP
	4RbrZi79eI3dJkN9fGhzQc4FUhkGftZBfwrY+1SipIt0AofppfvCiN0sq+BvYb0WvUbBN
X-Gm-Gg: AZFdTZccUX0psMFI5LlIUYkJaGbM7OywYBAQlckAEbEt4qD0lPf9WhKhsjo5Nic2e5P
	KABfM+dTvY5ME/LWNcnpOu+fbPpL3xmoqQ7cSTYtAP5uyIa5xM4P3fjQ6j43N1DhM+Yu3mIWlW/
	vM+imqBh6eoHuP9B5ysJrLLZuyF0tLK/ZFtwEM/v8rrcc0DEwPgWz7PWgTGrTmsWLm5p/sCxs5G
	vQQ7FzJ9JEx6EiT+l9DG7cpwHqOHoJWJDROiRq227DBv204Dy1T9CVKqCREApylgtz+CV2/eivE
	M8ha98LC7Y1NaMnFYOLfMKRMNX4UXTy0ZyiBOMLEytYTGvfX5eSJpAOVKVKSJ7C8rwRq602akCq
	iaMyDPSuZhiFvu1hK6cecrol4nTmCofR2zVm9WWNa8A37e2pKwndrKPz6kGP0eSlR2joHzIo=
X-Received: by 2002:ac8:5399:0:b0:55f:142a:f097 with SMTP id d75a77b69052e-55f142af1d3mr158008241cf.2.1797337351124;
        Tue, 15 Dec 2026 04:22:31 -0800 (PST)
X-Received: by 2002:ac8:5399:0:b0:55f:142a:f097 with SMTP id d75a77b69052e-55f142af1d3mr158007731cf.2.1797337350668;
        Tue, 15 Dec 2026 04:22:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657367166sm54034666b.9.2026.12.15.04.22.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:22:29 -0800 (PST)
Message-ID: <3c6c3e8b-51be-4db2-98d8-97e3fb08e22f@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:22:28 +0100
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
Subject: Re: [PATCH v2 6/6] drm/msm/a6xx: wake up a PDC left asleep by a
 previous GPU instance
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Antonino Maniscalco <antomani103@gmail.com>,
        Sharat Masetty <smasetty@codeaurora.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
        stable@vger.kernel.org
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
 <20261215-dpu_unbind_rebind_display-v2-6-c54133fdf882@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-6-c54133fdf882@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b213107 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=agzbVUHPyXFhsdjyck8A:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX/UPW/EipbmSO
 7GHp0TAjQ1cwedcPmkDn7oqjkkRRMZMczuIytlOoW7f3SK/5vmwxx6ROn6gI/j9Hs4Q94Anu2KQ
 pbK2y5vHJH8kN9rOwIKqqqmn/iVTiTeDEZab7SktfOZ5hqsX7XBOEuGPaUl+IjE0hihY2hpLm4D
 IQNDj7LTaaRPHxg8l/fpCDQ5DSmS7z8m6FrDQzcxo0H4s2OjWgvs31Y0euyqeSN9zmG/WiWQYEW
 yRTazn7of2xVldKUlNQMv2CDAS/jt+yX6Lo7/WKEUdpwtP6wJ/FL/quIHnAmWdRqc86BwPWME8d
 Da51bbxG/41K/WOgCkCwbpA5A+8/z3uBuM+PjXIF56Cb1baogMK9/jh3AOwmKJ+dJUMO49Tw5Kf
 Q4Pl4Mxfu/dHzykeXT3lAMLbr0v4kegXihp/YpcURKYgkd7y1czfbsnPnBOWqqQtkyyzEuu5pL1
 /WLSVzNfRJuNm6rPLUg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX32bwdJH4QiF6
 dx2HezcyU0JvxWXml0nv7k3GNBrK/zyNic/zoZ6URr5whw7uLg3pHPCBLrhtFkvttd0rDiD9+lV
 stihl8pJH4pB2bpQot1ljHTmNqvy1bM=
X-Proofpoint-ORIG-GUID: dAsyHysW8E8wxZTudOqa28xrjKNa1yNc
X-Proofpoint-GUID: dAsyHysW8E8wxZTudOqa28xrjKNa1yNc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 12/15/26 9:19 AM, Yuanjie Yang wrote:
> Since commit f248d5d5159a ("drm/msm/a6xx: Fix PDC sleep sequence") the
> PDC is only woken up when GMU_STATUS_PDC_SLEEP is set, i.e. after this
> instance put it to sleep. The PDC lives outside the GPU and stays
> asleep across a GPU unbind/bind, while gmu->status of the new instance
> starts out clear. The wake sequence is then skipped, the GMU cannot
> reach RPMh and the first GPU open after a rebind fails:
> 
>   *ERROR* Message HFI_H2F_MSG_GX_BW_PERF_VOTE id 8 timed out waiting for
>   response
>   *ERROR* Timeout waiting for GMU OOB set GPU_SET: 0x0
>   *ERROR* gpu hw init failed: -110
> 
> Set GMU_STATUS_PDC_SLEEP before the wake sequence if the RSC status
> reports the PDC asleep, using the same bit a6xx_rpmh_stop() waits for.
> a6xx_rpmh_stop() always sets the flag when it puts the PDC to sleep, so
> within one instance this only happens on the first GMU boot after a
> rebind, and the wake sequence still only follows a sleep. Move
> the bit selection into a helper shared with a6xx_rpmh_stop().
> 
> Fixes: f248d5d5159a ("drm/msm/a6xx: Fix PDC sleep sequence")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
