Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261942;
	b=jCVQ0x5wNsDDdQQ5jF2oF1VVHeehOZJVaATGuB33WwOVc+7JvcSirevDR8TjiTBwI9GV
	 zU85rb26f7K5kezvsSsJMWBvJorhiHf62z9v6OcNbRCFPRg3aNYbNzWJ8sXFpwhENlcoQ
	 7HdYp1wBYZRJtdVNb4fS+dOT5K9ZTdopI5IKwKaxMMDmIZg+fNUq1Vn4gEYzINjIsNibm
	 XYTHbvu5+iOJ8UWkzOMJ96FyfBZb4rLT34/r7waXX+kXa26Z20u2+EOmazHHnxiUCU4Mj
	 fOBKGIFPeS+UszT4ycj7H7A7OxeF1KP1i5daUUDDxJgOTpGGxJewtVkzXdKk/UesL4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261942;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IFyE7BGHAdlMn9h6CxRhH3YbGdvavVRDiRTLifah60w=;
	b=mfQt0GS2aeH++PXPN5XAh4b2ZXWxnLbQ5ZeWC+bfvOBcKbJws1rg4ecOnbO0wWIC+BM/
	 FpAnqQPw+wy9DaY8RL1rWaVcLYHkHhMYwyh0uzM+D3LH6H0lp8B/r9yEMa3d9khRlEFml
	 Et7BKb2LMkj8qm3sBlTqg41JzKwB/yUEU3MJ1TW2o2XTkZqFK0K5L9gRdjj6pggLXhJYK
	 2oatdRo07cVIV6iRavAzzRE5PeViydP5TzXiDwDRYKMb4s3/sGHSTJcsyZf0Okh2YBXfq
	 /lnAJqFV8LGbiOP9rSXbvUjgkA5gp4/x2rS60cpcdfSwi8qemY3G81BHyNi/FxocRDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=blwevMuK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P1+vJ6Kk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25568606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25568606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=blwevMuK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P1+vJ6Kk
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjrcK3671859
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:25:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IFyE7BGHAdlMn9h6CxRhH3YbGdvavVRDiRTLifah60w=; b=blwevMuKnjwDBBPj
	mLBWNgXgUsXuYbmbRGreh0crXYtZc+sRgib1EIDloPo+uC2k06Mrjy9bmz+ny91r
	zSrCoZhkje/qAvoplOssj2uf62xvN7/8zV1TQmX2M9bRKxF3fsT1jn3q8iNo/rN+
	a7Bs2ASpnuRSkMZsHYL/tRQFhXIEPPea8BolYk+UiDsTql4F6zjAe7avpIgnvnCy
	pMmZFv4RIPpXT5uQn6yNd9IN7P1QxMv/zJiJVx78m8PY63BmRQnV0qXmt2wOtqd2
	scoHFIneRxCRZ7wRZt2yleLzFz7n46ZyfRG8JQs8WIva68RMhmmkhenuQI+NoACm
	PF+Cbg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ks0m8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:25:41 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9906ce36960so67943241.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261940; x=1797866740; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IFyE7BGHAdlMn9h6CxRhH3YbGdvavVRDiRTLifah60w=;
        b=P1+vJ6KkfB9lcItRE/t7Xtas4hydTROEHjrIII+bblgQ7Km/sBfr5CLTcxj9m0k4jJ
         vSoDmgJ6JESTXXByYnihguZTv/ta1WvaK7ixVwtY3iQx1L0ljIfcQpQGqUznwC0KSCpX
         TRE6WO7xOnLm8gd+rIEVE1A3h4Tw+jtVkm9MJD9LuHXzKh6DBdhoqhlCjrR2yIhVGZ7K
         GcuAuJ+9HVhaMEVoe0xf7IV99wO9Cb6UQG68e2IbTFh8PZSXEG6iNf9Zc3r7I+ZfI5kT
         3cXKXgN0akAJZPcPipucNQsdWy+PBchEbwSSl0b7LscTKMyiEmVWGe+NWIcOhAXkVPDP
         RAIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261940; x=1797866740;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IFyE7BGHAdlMn9h6CxRhH3YbGdvavVRDiRTLifah60w=;
        b=AL4IpvROYMZIb/ky7ktzRj5p3Qp2Bndi5UbEvKwONJJs6pS0mfeyrzqml1dDwlu3a4
         vHVCm0ffe3DT5l9bF/+bqAx+9HaYqekoF6VcrWyWcc0EVKBTM+WX2bj5dKr+olkOum5g
         mlcDqGURAClNTq/+xJH0FAfHZ6eg9sprHHA01tZwubr+XMVjSg+iw6hK8uqm8GFo8p06
         k96U+71YChyg2DpZO5gTicRWNSTjiKwdrcb4rYwqX/pXprEgXjl6/MPkOx3IYYdfU5Rf
         jhvhBFoVFxzQaQgS4p3yk2sQiYQaKFXN4+FndWS/Qb+bAoFvenrmgAf3UVe4hpJP+RuI
         WKdQ==
X-Gm-Message-State: AB4q+uECNGAjrj1Bd3qxojseyWEj7PuWn6q4q5zja3VqewcMCgZ3Pxvk
	OAvPZjb07WS0BV2hAP/Au6qDQsTMsxl3lHkeW4bEDLux+0K5dub8YYqEKaZgBZq7xskc4FnAetq
	wHgXSSR7Sy70A9KAZYPphoVXu/m4f1WYPiSesVv+2hPl5xeGPIqJEDe2pZKJv/hH3boNz
X-Gm-Gg: AZFdTZeJRBfX169FTlHpisgn1eDV7WqJ49tU3q+HZESXs2t5D4s0ivCaioD0QTjIpTH
	GAqpeV96YBKjGt+VFi6u/zrL7pp4CjXV+iQfSXa+J0r1tUFIc3LnkqLwzfvsqTJkdLKEiqV7VSY
	3Tg/aHE5nKHZ+sEeNV46c2CRlK98Sh+Du/2tIFScKvaLzxgujfN4zJeDj7aK386S1NezuPkzRMw
	mXxkUnAkZtTp+u2sLPumjVUeFgt/Jn2/OVpGnPPijkydtTQTfHl1FNiIpnPcOUqcJ/MtS3nnWeE
	V1XB9YLiXuxnIqYwfnj8O+LeXdOuri7s+EtbmXOyHoS3Jgf0juGlaFuH2YRRTUc5iu9OlOIWDT0
	8IHQ+oLEmcV/mZzViYD9EXL7qCzBUYSX9GmNiznDzgRHAwir8pFoKttJ37Rd2lod92JDZ9zA=
X-Received: by 2002:a67:f0cb:0:b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db874cceebmr3352042137.3.1797261940411;
        Mon, 14 Dec 2026 07:25:40 -0800 (PST)
X-Received: by 2002:a67:f0cb:0:b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db874cceebmr3352015137.3.1797261939921;
        Mon, 14 Dec 2026 07:25:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c5c026d322sm1242231a12.15.2026.12.14.07.25.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:25:39 -0800 (PST)
Message-ID: <5df68925-04b6-4559-9026-d796b59fd45a@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:25:37 +0100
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
Subject: Re: [PATCH 1/4] arm64: dts: qcom: ipq9650: fix the TCSR mutex address
 range
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261120-ipq9650_various_devices-v1-0-14f53b84c42c@oss.qualcomm.com>
 <20261120-ipq9650_various_devices-v1-1-14f53b84c42c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-ipq9650_various_devices-v1-1-14f53b84c42c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MSBTYWx0ZWRfX9nwfVuSUizHs
 CneqvGR8PI/4ZnjWEeVe5dVEpq1jt5tn9G7IoQSRtIxfpTrJse1GtyakVJut9GLC7DHjcgYTCx5
 X5Y534SksejK6MvxE56j9RZbTwiVpcxPYWXzl3uho2dRIjd8HT6tqPnlOS8D3/lOeKmxLth4TOf
 oLHx0UeBZBfAAxhsf/1lc068AjyRvrYlRpMDbyZ4Ciy2QydhQFtq9bWzb55jPWxlMW7ASW3bIzp
 M5FuskPz35gn0DYHB3NdRzlZWwtWRTdUn3bGDlNjw+AFIU7VQP33HanN7Edjr6L8Gpw53gNGw5J
 RmYFhYN7w25SoZYWJN/1iAJQXcMi9+D0xNzk4uTiRKUneTMgde+8dXxT3+k4sRARvs1yKOMBSHX
 GvZAwxkzQKfko+wmzQB8O5wZIBqn/UYyprhlj3KyL83uuiXXYObKrNNOXBKMrT4kDdIYA6wpXVl
 qSe3JSWCpI78AaltLgA==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b200a75 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=iO7Z9d539XdOpRfm4J0A:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: mnnMBiGLxdJqPzVx8keXaf5U3NV9CTsN
X-Proofpoint-ORIG-GUID: mnnMBiGLxdJqPzVx8keXaf5U3NV9CTsN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MSBTYWx0ZWRfX8XyQoJz+EEBl
 WY/J95Y5wNXh+BbPvNdeBZQste1Z+ohqQTMiG5lLxIdrYNl/EO4OS0L42GrbIYlKmG7lDZ+G5we
 xlu0J7uah1OQqoZbNj7CButaKb6vADs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140061

On 11/20/26 9:59 AM, Kathiravan Thirumoorthy wrote:
> TCSR mutex region is 0x20000 but it is mistakenly mentioned as 0x57000.
> Fix the same.
> 
> Cc: stable@vger.kernel.org
> Fixes: 8cef25a0044d ("arm64: dts: qcom: add IPQ9650 SoC and rdp488 board support")
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
