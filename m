Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916807;
	b=u+C6j+MYFtTLOKLM64jwz//4LkcPesxKV62uzPXy1j4BKNDJt4gVSwsYGhpurRhEY5BT
	 mzClwkNmbOk+NWvp3gnHVS+7HF5trSzdFuJL2p2oldc1LX8B49EpbVJ02rCaIw+ZtfS0Q
	 RWBup6fk+Ol+C0zUtQOtKi2jU7RLaO9btVuj35LehpbHPJHuCqZVbGX8/2rlDMwEnUxc4
	 O6MmpNCmPrUWm5a7Xu5/gsPsH6mNkEoEnG17wMdJz3PrXLTZIARctI5S3DeJtsEg/EQlI
	 J5SK8LUmprq9NeTsh8hcUJ1xbnB2uNWDEt6YQSQJJRG3p25WJX0FMYSYM6SVb+tmuNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U3OpuYsOS5H1q9iIaIuQ0B6okhdS6gJY16VA6uNjMys=;
	b=zHcfqqkkkcxrWV9NE3L3lib0pLQAGWiwmiXafSXsgxMfwU5FBQ+2yZyIK+Vv5er1LQX+
	 Y/G/dnaN+9xNtCAn4GM+EolnnKKpPjJiuYWOwn0+l1fIeGKWj9sF1YQwmZgNO9pZZdWou
	 tfPfVPDFkJzoN8zLJjZb3MxV8IDfEUczs0yoGT4zCXPmVpvczvODnBvRla1ICoxz9lh4Z
	 iQHwtCeNHrO3zSxn/jikyfdoREbYWow4lrUPJiIN68W9/DCrI6nMszhDUKRzq6noZO5H6
	 83Y3YIpH0/xzwxNuU7awVcu0H04Sh8dhER1Gg2bXAKujdwEB9iLlBUvhYTRqWqtxWdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uz6P8DT7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=byz3pxxB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2491606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2491606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uz6P8DT7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=byz3pxxB
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEWm2b3227838
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:33:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U3OpuYsOS5H1q9iIaIuQ0B6okhdS6gJY16VA6uNjMys=; b=Uz6P8DT7oC0b9tKK
	xeVg8GJkMzHmGvqBsy3+Dj4Md909LVoMnWG3KxSuMG5PnyKLWjpTANY7tOR4M/12
	xQRJ8YJ+eFsLBhHUYPLj0oFKTT0lmGPRNk/BTP18sPGlPUFu+6MLEDzIkj7EIxbY
	K3lGzvInPUpfBqQVtti0ex+HAj1lEyMlAFgISOkqp195v081s0wu3WixQzISZGCM
	KpSLzlYu5MdmPTxFlRbu00H/jhh2rF6zTOXHMnXVWqDZ1wjN116HCKNnvdTeq3rB
	QYrmNFCQmg6mQZauR/ItSvFOBV3p7Lf0kKMk4X1WBgG1kROb9OgH+v5CT8RhgmDB
	3ydHGw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg89fn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:33:25 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f01662579cso179423e0c.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:33:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916805; x=1797521605; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U3OpuYsOS5H1q9iIaIuQ0B6okhdS6gJY16VA6uNjMys=;
        b=byz3pxxBZDNlzw03IjEwGJisjIkE4eRf0m79fGuhUkvhYFueCwflI/a9ofgYS4TnCF
         N7wvlMVdHACfmJo6vjFRAUZcnum3t1GTquqwup0/iCZvCVeom0I/CfUrxVasAVpnUEah
         bfRo6zfiROMVuy1tLRgK1BGHHqwOQ8BaNr2PBvpk48dLFTKK/grySb3wMGTo8NXdcx2M
         4iLQ94VsGg5QrzzDIgC7PhnfPxwU3nTYDXlqZnGvnxSM9H8PeRHX058tUvQTggY46ZjE
         7T8/2PzYCUnewNj7THgpo587daxqz+osm57ZViOX/PAywIvo2W8kI63L7pWUIPITSuZl
         50/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916805; x=1797521605;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U3OpuYsOS5H1q9iIaIuQ0B6okhdS6gJY16VA6uNjMys=;
        b=QJqcmDFwaCyWPzGPnbap7teEHcTyStPPS/2lxr4MpMg0zFhZ7ydv7/nzMhWoLgo0nk
         AHtfjUddaq9SM3cZfWM/s4ohIEJdg9r4g+KSFJIMFQqfHaTRtu6a74HbOuZlkGifSgjQ
         RuTb00Y2ZM+5VKM0AknbKDp0EJOqpJvdER5VXcByWU2epGDrDQ0tfkOt/icVamT5Ub/+
         huUmmr/WLCVPZTNd39xXmn9yMi/Bxckr851Z9bu3S+5p9G3Pl3R12pW+IO/kq0kvR0Yt
         jIvX2eXNyrEnTJrquc3bVEfJeUjSqD5U33jtxD2mqrIvZWO3AErT4bXM1L6Y2mL3hht6
         Y56w==
X-Gm-Message-State: AB4q+uE/JcEa9AnG90EDX04h98bOaZ86IgIWLoSokaKf9cuRTmyAGnGi
	maLDu+3FoVv0X1F1gF23XDgzBoNSdtefE4v4AJIC81obve5XgLeIfapXASKwN26Gl3fXGSlYlIY
	JECocJH+wOPSYgkTLQRPPYYRSM7ma9OzKaHWf1rfgqH7qbxuLp5Z3TD3zuDzjp7RmfzG7
X-Gm-Gg: AZFdTZcnnjywk/jU8X0p9IRKqZGCimFydzwZ5dWQkAdz+f1GbtIhKD74AJOz3hSO7F5
	hSMsS0pslSOUHKDyMNZ3zUe07iiGkzLfcjXF14N94JNgOlJbI+W3IdpWjsfVwmemOfzjl9J3tQM
	JP9KCq7W2iDRPFV/OPlRekb7QYxoaWENJnn/iTKrETcTMLKrwXDQANYSRejhx1D8tx4ZQrU/WrB
	sFBQEb2BO+Z+Fprt0LPoZOREPV1grAAWPa1Vi6CB6B7G3nlnRue5khtWYSGP8kQaw8oRfnNDYId
	rSTy74y67LG1dOyO5EVuCwoQf5Q9a5Do1gnJDAX4Q74btgFA6s5czjjJBpSzd+5jefzXERz1gmk
	Pa75d6t04y6GjclpxKYo9iBZq0ikh4AwTOp466hxk9RI84LXzKuonJJqo94SkjWZNWDGH1GA=
X-Received: by 2002:a05:6102:2123:b0:7db:1a5a:e397 with SMTP id ada2fe7eead31-7db48f930bcmr3913148137.3.1796916805271;
        Thu, 10 Dec 2026 07:33:25 -0800 (PST)
X-Received: by 2002:a05:6102:2123:b0:7db:1a5a:e397 with SMTP id ada2fe7eead31-7db48f930bcmr3913100137.3.1796916804773;
        Thu, 10 Dec 2026 07:33:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66673e70sm1979029a12.33.2026.12.10.07.33.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:33:24 -0800 (PST)
Message-ID: <ea8eff76-87f5-4a72-905f-0e6d9d0798c1@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:33:21 +0100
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
Subject: Re: [PATCH v3 3/7] soc: qcom: pd-mapper: Add CDSP domain to SC7180
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroksm@mail.ru>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-3-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-3-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXyf65oGyybuQu
 iKXfiKh8xI4ofGWGP/CUEJL5opPGM6o4BrOItorGRz9fPz3nvHS88qbD6g+Uvux5mv1YdEg+2NB
 oE8931H5iu832YHyPfMFvTzhTNnoCh2wSNP55WTiWxxdjbrUxq9FNy/+sOA9fJFufatPToVlaYf
 jDnk0UJdlbmVwa2jCzRL2u/S7r1MQy846Ko4e43752iuD11CZ3GsBZ7iaHowrXICTZU+x2a45AV
 O+ZQEFIfuHiDTMU19cI3KkZMF/Fjz/dU9g4E0zFoRNHL3eJ1uTtNyE2uIKAJWfV7n1wtrRghaOl
 rn+yjMco1MaETp5mf6nEODntpqyChRK7nsyZkpnEQyMm95vES4SqEPIPiWZUsCMelgJRUW5gALK
 KAXKgPUp5Daku6wZJ8ooG4PLem/KBQwmAO2PU7TjLUwJ7vyvzRAWJru+4Uma/jTfGBYqDXSKArC
 XC9zhAcfSjCdWY9w5EQ==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1ac645 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=RgBw9RmQAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=YHDNTSqJ_JKDQfqsXdUA:9
 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: iqohFBtUAsw2-0YqISB8BSY54ExlpCw-
X-Proofpoint-GUID: iqohFBtUAsw2-0YqISB8BSY54ExlpCw-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX9iJ8QXen2sEY
 uAAZ6gT58OK+x9yD0uq0gV2FX1SpimIkd+UrVHi0INigAgekrUfUOCSBflIKNgdTnco1lUZonAf
 Qcyp11Y9KJokEagDvXcZo20zQLCRNR8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroksm@mail.ru>
> 
> Add CDSP protection domain for SC7180.
> 
> Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
