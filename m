Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145354;
	b=HCe/2FyTWrAcqks4on4Og1RGrrBA26p3BUjaQQ1LDSeVcUof4mena3hEWEnk8BshYcsh
	 fwNRZnupxyWR19LmaNVok4mfvcZ2yfuy3SKcyAmTHtUE8DkScwbDNEEmTay9oF5XOiO+A
	 7wrAABJlPkUspVJv/nMAO22v3u96RmAo/URB3niytAswvgelFnTVu2mg2gie3+3DBrU49
	 TPyY6KFP86Jv5mk92cZ0POfa5zh69Z+m+H/DgX7OvkODTYqgYU0IfmxFB2TgNBFmeBkTD
	 N2wMpVqE9XZUmEW012amu9XjlTlvo4ZjTUSWIlisiX6Kmdl8VJ8zpNS2/GUA3waEc/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eiahGxIvbE+cnEPHRIp0HcG/Md4a0xhfuKXFLsQJYuo=;
	b=v9I7S0QCJdrpgMvk/EyNLck50+xYJBY8BxnKZJJ/VulVLugnF4/EBciGpTZzEhhFXIdz
	 iSR58sVtK1EignLS1v2dVe2LWWoxDeNGBHCWmzuAie+CE3o3lEE5mvpY65sRY2W8/+ZWX
	 GHgLf81zNEknWUM/wFz0o4pr7omU7czJDsWtJqrkIOReFk5XVnC3CkmGJdkeq2DDDZEpW
	 OpqiL//biJTdrdogYO6sQyU8yYNapbT1CU8AcGlGiHVcGA/KmbtMP/NGaifRtSjcEV4Bp
	 yQUcsy1Y5JV2Jk6DVQNL0hmflWYJRDCvMTp1wvJPRjT4i8+o0zqJPhtIQVfpAeuIX4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j4HQJTc7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dmBa3YXh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3CB606A682
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 17:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E3CB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j4HQJTc7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dmBa3YXh
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7WKc283863
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 17:15:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eiahGxIvbE+cnEPHRIp0HcG/Md4a0xhfuKXFLsQJYuo=; b=j4HQJTc7YCNrpGId
	1dflENbntGm6tPJKZ//XiVQSUj3aeCswwWUCR52L7vGPLTumUvTC6V11FLoZrXdc
	KlJ4tsebHbmbRSa+/sywawdxX95PFtoKi+0UVJUzoVXL629N4Wv8cEE+MeiODcbK
	4kqt1wPHvD0Utf6spoAGR1sjLJTuvT5T3NL0hV/m/U1BuJbJt5SY9YXVSQWZjNKs
	2KWGdXbV0FWR8cz55F+1uWGIlvNNmOQhuvvV9UdvwgcphO/14z8uibq1R5PJaAGn
	xbIABJNzpAcZ2AUbA0MZ2hRMsDWulWYOI+AzlL5p9XizQEale0z3yyMPDP7kgeoo
	ngsI1Q==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng2bg8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 17:15:52 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1383723dfddso12220450c88.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145352; x=1796750152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eiahGxIvbE+cnEPHRIp0HcG/Md4a0xhfuKXFLsQJYuo=;
        b=dmBa3YXhKQLtwDtqLkJXGDG4GwE96wjVvvnuqlUUIH2YdotFejemNsZMPdzt+W9SJE
         RDA4yq2zyyNL4MwvuPqH0YxrAHsnpcvrwoTvfFD49rGVy76iWw4NihmSdOM1004qDR9u
         yy1a+pPEsr6SwQ5tnZgBpE6hrmr8uuWniJEfIT7UV7bFCDFRf3xl1vgMZE1bcTkM1XrV
         WOMyxJ6e3MSmnm3Ah33bTRr0qTHj5sencKICGH1pg/vMSksRQlmn+j1MP9D+0RBmf0tD
         o95WnmjoE8hy26rDJIoOPU9u4SQKT2d/jOpRi3UfRxN9il7xIHgt9C0SBIZfGGfFjnIE
         dZeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145352; x=1796750152;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eiahGxIvbE+cnEPHRIp0HcG/Md4a0xhfuKXFLsQJYuo=;
        b=aCzKBwy1pX70yfhJiPJKTRA8s/gK6+o4X0AjeVvEet7Xw72Chyjs0F/L7noqI0tnes
         XnEHgGIf2urYrdqBRufccoOEQiiFnCfPONSmp90aTNofHj5q5q4HIa2fbSqMi5sLi1++
         hhLBadRWA24fNQ6Bp/ex+UIS7gVnXXlS+7Z3OL35VOfrjqb2JQ0947GzI5dWACruthMz
         wn6s74iXK2nHjPDLFKHWcIWM8Y0i0ojAp6+UMu8o3fcZbWjs0+puel9Gie2Z/zZecXig
         w5VTg+4Alu68F4erh1x5i0wy8Z8DyplE6yvnkXwOeGaHVv1HcI1HQds7JCbKVMSn6xAt
         TZOA==
X-Gm-Message-State: APuU4Z+/Of5I9uifxlYwlQG2Dzcq+Z1QUWm/lmkqdJnEBnV3QHgM2lv6
	hAHwmYbC/sOh+PmYb8R7z3hEdUY1U1XdWPE4m8BbfEw0lyA5hfjXrpsD8UmmvrevMFYHyqlz+47
	t6XPNxYvgGBKpV/1CLodnSalrCyB9DlkYnSHZWItEUgVUn+MYTcUuYJG4qUfBcLy+e96r
X-Gm-Gg: AZFdTZd1OYeJ5TRhxiZGLJwkPFhy6MaBuzX9JG1/1xAMvxYHwNaAqy8NHiJmCh6wZNn
	2hK7/16sI0eNgYM1bTm06HzSAfins8dT1cEGcx4YYJESm4ZPPzAuWnNPnv8/jCNk9wPCJ8lfXnQ
	xw7WEViZEpKN74SWEzi4CyqWXeLhzob8HwcHz9SCfIvFIhOm4XOe8vAtxCGR9nmuWdpUZ4c5M8U
	C5BpbHtOVW+zDax4mF7Tu8rc0sZhwis5BX+5FZtJQKS3Ado2Xq8bphkhwN2tVt/he9hah/GC1E6
	9HcoAFZNtCEhZ2KmDJlWzBHpNbPEaTI3jr1+6KHzzR5/FXpVc0aBdoGBfT/CtnFeCZzweMVyF41
	18dgIM/bPLhOIULIqELw8XCuUl5wpoZ4vyiN+WwPRicL7csPz/Mmg884+Mrz3ALHUNUrz9+1ix/
	lGTepDt212
X-Received: by 2002:a05:7022:3c04:b0:188:e51:e86a with SMTP id a92af1059eb24-1b5567dd1c8mr28637414c88.2.1796145351981;
        Tue, 01 Dec 2026 09:15:51 -0800 (PST)
X-Received: by 2002:a05:7022:3c04:b0:188:e51:e86a with SMTP id a92af1059eb24-1b5567dd1c8mr28637378c88.2.1796145351244;
        Tue, 01 Dec 2026 09:15:51 -0800 (PST)
Received: from [192.168.0.112] ([124.123.195.248])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm46001219eec.4.2026.12.01.09.15.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:15:50 -0800 (PST)
Message-ID: <c271eda8-41ad-4113-a7d1-8e7b5eb7ab8e@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 22:45:42 +0530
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
Subject: Re: [PATCH v15 1/2] dt-bindings: clock: qcom: Add LPASS VA CSR
 HeartBeat pulse clock
To: sarath.ganapathiraju@oss.qualcomm.com, andersson@kernel.org,
        abelvesa@kernel.org, sboyd@kernel.org, bmasney+clk@redhat.com,
        jbrunet+clk@baylibre.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, srinivas.kandagatla@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130-master-v15-0-274a1526c9d8@oss.qualcomm.com>
 <20261130-master-v15-1-274a1526c9d8@oss.qualcomm.com>
Content-Language: en-US
From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
In-Reply-To: <20261130-master-v15-1-274a1526c9d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: jAiwV2S55AOoYqXYLJgdUuE9b3ABFsM9
X-Proofpoint-GUID: jAiwV2S55AOoYqXYLJgdUuE9b3ABFsM9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfXwr1pCLtZOqB0
 abAEJv1FaiCDk09EjkMDqnYMzdv4kgGQHg+6sQcijFGVm9z8zgVoy3EfD9E5yJWWlRuShQKhuMQ
 aAHMelfcl0C4c+0mjOX6g1qrKOmwx9UMrZgiJJjwsyJ8/BDFOBA0MfANuWvpM7NgSfV4QuYDjZt
 Lprwrrer9k9e/Yf0mypm9RQdJyhl+ngYsegcv1r1zeSAQsUyy08YTsYFRJvdYrYtU+dJ3rqK2Kk
 J+e4BEnDppXDvfHqbAhBwE7orCfaKDSj4xoSXnL7+w732/NrgTOqHQrKlv23BTMlEPnqt390n65
 TeZzyNCRRY3vYHSk4EpkAYSyEGhxQ/7JSFflcFfy1MVMmOO+8jaVKByRy9vhTnIiQVtbuc/e1r0
 e4p53dgFOGDUKLpkKYmxAmb6suFRB8gKCzjsndTUY4ceYIeAB1FxdpbBFhKWNaMtTmP75QDnrVV
 BeaiAACjJJ4WfEOUg7Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfX+ChScv2837vk
 wws+oy6mtMDhok7Cx6rY1g9RAZYcDT6pwy2cb5sC9tm6BQVTh3naqFdwM0qPsEsRxnuDvd5CU97
 N/L+5KzxDUi07MMBOOJuLd7uQ5DRvqo=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0f00c8 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=qcU+i4YklDz4WcptnmC1vg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Y4doX2lIe-IihnvZzhwA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010068


On 11/30/2026 9:04 PM, Sarath Ganapathiraju via B4 Relay wrote:
> From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
>
> Add a binding for the Qualcomm LPASS VA CSR rate generator node that
> exposes the lpass_heartbeat_pulse clock on Hawi.
>
> The HeartBeat Pulse, also known as RateGen Pulse, synchronizes the
> start of DMAs and Codec Interfaces for the audio usecase and can serve
> as a periodic wakeup source for the DSP.
>
> Require the LPASS LPR and audio vote clocks to access VA CSR register
> space safely.
>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Signed-off-by: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
> ---

LGTM,

Reviewed-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

Thanks,
Prasad

