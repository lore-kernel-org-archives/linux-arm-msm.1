Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640187;
	b=s7CX1OQJY1/k62GV643ktjQMdQmAqxUkjsvgtbRPrDHUqfJuQfvA0hDpfL2IMRDsN1ja
	 4qUdB6hQD+t6rFC3BxygpT7qxir6mBC84bCtiPBdLPO7oNZk1y/WKjeibtBGFJpJUKNpO
	 E4oxGlK5bO2fWV8mf5phy5i+Uw/h4ui50xmVoyMrK2Qdb65A1HCRR4P4k/WFWnjYW/4M6
	 3RJ7w5XLVKijEKKF/OoGaEJWa+/YaY3UcrWH+r8e+BpWYaBzjZ8F+R16uEl++M+K8LYim
	 zw9TS/ndTXVauQkiM7teYoMr57Khwj0/VfoaFjqjndMXpL/CRbJUiNQfumzsrKATfHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640187;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=;
	b=yRjp1xwLidvr7eE6+oyVqSXOnbdTwyK1ifmypjulwE+W/lo4Jb0mcluy524xgtX1vap0
	 qS4EOk5eqRVwVnhP3dlCRsYy5Y5S8FiEcUrquj1hSKpp+Qk811q4sl4tfQeVm4rpRpQrX
	 i2p0lQ17dpARZaZ2SkTiLrnCzyqDA5MViYtxh2YOFXoHqKpASdpZ1R54I1b8uTpBecf44
	 w63sr7k9fqk4ImuqFc4Wits4ndl2Q3uCDLv3XijvV0RIC+rR9HTkR6e50fLgDHcfYpaBy
	 YvMyiO3485DW25WlnKQ8dN5mveqSB2dkvSug8+3AgSdVWx48OFR2PcxMHzms4a+qZkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="KHj6S/fd";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ffKbn/0G";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E1A606A321
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 10:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E1A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KHj6S/fd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ffKbn/0G
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APwO21528289
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 10:43:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=; b=KHj6S/fdDfMsAHjw
	COdjbi4ocJX0kucIyDSEJiI3Oayf8cV1/v5iFreRA82RvtMso+hXvCe+wTG49tQ2
	vDxAtL2Dbe4gWDa+uni0eqRe/cynUXcHgQlq+HqFMl237uuDQW35yNO2+D4YoIRB
	a66mfbGgefxL/i1UARk4W5tuUEhrbtu266YrJ5q2Ad2Wxrz9TMCV2I7pvEYv7g6Y
	skn6FtFw08jYsOBzJ46KZZ77aPwEj/Lvx7Pf6gn6EG4Hwj59om0cn2HN1saAgLMS
	osdLo0rV537BMShYNsHRuf6l1t4EsmXQrqjcjtjUP6hv/fUpb3kWUhTfpOANrbCI
	nzYfxw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsg4h3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:43:05 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5360b8cf8f5so5788161cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 02:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796640185; x=1797244985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=;
        b=ffKbn/0GsOSQ/1JESGK9WeTxl19zw5k7PLL8+7fcLknVLRCtMfzaV2TMYqBWkffg6r
         95NRECYNXQMZcj2Fw5XxhqsQNnh4itfW2NEYOwwjSkRf9Wo2zgipekhcxFJx2bXrML1h
         cXB1s63QBnPLYo7hi1YIlLO7C07+5VVjqM6C7kvuDbBRvy3FMhhPLLW2d13+fK1v4+M8
         eyVbq1j9AyWYae7J9JcXIp9PXCEXhDP661a2LBmBi0zFICbplDuCVCg3ccT/Kjo2u/JW
         eh7iPywJEo2AOz++iyxLcI1jMldqH1hiqtjIEH21RI4M5Pwdm5fnqJGphmQAkGN79jXZ
         J7Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640185; x=1797244985;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=;
        b=HXC74wCk9NseW8qDlEsVyjdqXQeVimvdji65uU6p191ESbRryEDjqmaMbnWuuAAHng
         sTqGHYtpeE9qMlQkGUqCEyHddvvyJRgmfqr26AMLDaBc3+XQaerELe/ddCZ6j/7tKCQS
         sYD0zmKw78JvSStYo+bAC1UJzX4tZoKTztm7uEGKCOvR3qD0H2O8fvmyZuzDGM3Xzj3u
         IBJRL/hJ5bw8vprJJ46JNqRwWN1by0A89QKD2uxqudTXJ8kLqgUCwDWnrJFw2E6I4PoQ
         zitc5dqEuL/WnYyRsb672EbKk+bIlgQqkKCQWOMsRoABPVEr6XXT6b/AYpD5v9MmzhIa
         95mw==
X-Gm-Message-State: APuU4Z95nJrFDUv61GLFcFqhu3osQCycseSQ76jXgYuZaHEG61dtmFTh
	CVY816vSP5JtX2l8BJjhlaydO0f7tx3jt9GcMnp2bd2Cui5u7deEaZNJeJbR6avB0Tahj1dCbzu
	XeIvUGAqOrTguqhukWurSt4t+mSxqdp24B/J91eoCRkCH+gGBrElaXOjqz3qFRk4bgYIc
X-Gm-Gg: AZFdTZcMUpcyYv7rvrfDJzGFM+8oWtjOh+ZIA3MgYbJ5eo6WmG+2+H/18krekQ8TBoy
	6fAEpNlCG/9pKsRt94ABOTWV0ADbMg5YK7P7ezxY++fYZALc6//dPfIlWli8pqcw/C8L6f4l4ot
	ISO31kP9rn+1U8pKNXYw1+HlOg9qKwkgVesbzv94wchae9KhrU4HRzCp4zqrbpoMa+1yOMazB2+
	Yfg2bZ624DEi+SpU9UIXqq/4fZ7Yquf1p/wWq4G/n+NPpd3vSW9QIgXQIVKUWcHg39BM+QD46gR
	Wi/EvBdULov/iTDIwXuRerj5vnu+0NAGuMBxdjv1uoMNLqWpRtiXEw5Nu/nFdsCBU4vP2O/EUjz
	k4uCicnprJzwKXNBy6K0apu1dvOnw8UJBTfGz0Hc6TxL6vGVHJFfQ6+DJVUNKQMke2h+OaQ==
X-Received: by 2002:ac8:67d1:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e45ebae5bmr110747741cf.0.1796640184946;
        Mon, 07 Dec 2026 02:43:04 -0800 (PST)
X-Received: by 2002:ac8:67d1:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e45ebae5bmr110747421cf.0.1796640184392;
        Mon, 07 Dec 2026 02:43:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55157e3a1csm208494166b.4.2026.12.07.02.43.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:43:03 -0800 (PST)
Message-ID: <0ef2f152-076e-41cf-98eb-7c705e2a23e6@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:43:02 +0100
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
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: eliza: Add interconnects to
 camcc
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
 <20261203-camcc-fix-v2-4-9c7616480ce9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-4-9c7616480ce9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfXyxCT8OnbyoRL
 hVY6yFyqWZ7sZnrQEgHPQMIWmD15srqsgyBZo6/MLt75ougSzL9kG1aYg9nV5kZj5yVlbODY/1j
 iuHmUtGevmYym0JNV1+THjJ5DiqKuA0=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b168db9 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=e_6ESMNieJVN7PYDpIEA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: zFIkp2HcBoQe8ySvR9nxfWc4hVYq8aXt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfXw3HPEFOda8Sy
 Qd8T89stESK6bPTiMdxjotIkW47nFYTkWLuZS6oGZrf0CcrwUEWp8q+nfn2IVQIBMFkfns/hWd6
 whUV5WtwcPAWXpVR7ll0jReYe3WYcxNkJSaeQc1gjPg0HkgZMHQD6AMvS3BiDS4VnsSOQBcIJBz
 cfnXejr47WYDj/HvtwIMxjIyHp5JtW445qCDiRjjWrq9nRcrWYk21ZpzTBe0h/Ul9a5CETwHZUC
 sL2OOGh23wITu15eqr+251WncDRv6a3C6MveyyU+1FSl4z2RuK+NxaDjgqPRz8FzivYhK+pjGMi
 ohv6Oho9KmTXMcCx4XQZDhLbwXTb4OWyjv4xO41FnPIpTtc7E2joIcl0gEJa4gwnRo04Toe2QB4
 s/NQPPnH3T1OCl3UurZVdb4kgFbYc4mrMG7O8SKT3SVH3T/dmHcp3OUgGRaLA7RIJgJLQEDJry2
 DMmbon8AeCjN3jTn4xw==
X-Proofpoint-GUID: zFIkp2HcBoQe8ySvR9nxfWc4hVYq8aXt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070032

On 12/3/26 10:03 AM, Wenmeng Liu wrote:
> Add the interconnect path for the camera clock controller, which is
> needed to keep MMNOC voted for while the TITAN_TOP GDSC is on.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
