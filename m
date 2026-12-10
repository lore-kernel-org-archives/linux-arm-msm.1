Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900465;
	b=rDAYmomaMnsO+QhkPdensFGUzfdyhtVgxujduyQjImhJGcnBp8SlVc2t55628+0S2i7M
	 3j6Y6iQwjW2KLyJSNUQRnG5lytVmWaaL1TstZRgAi+zKePnVQIYQ1GzIiKuqNreHMOUhm
	 9BoCQmT/M+syNPloOy3NmOOzQbauKoph7E5aYMA+99w6iid1yYP1l3760tX6sHE+0qnu9
	 EAvydOujI72UlhXcGzIDmT5J4h9mO90SA0LORYHzoDYRW91JMXbu2Gj1bIiI/xqWAABpS
	 UloicvTFhBwWSt60YuUU3qT76p71/7FcSZs8IXkaMDX5jvNkrpHpsmZGz9yo+tN2lWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900465;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dovOz9rbqn29xKycUufg5zawpACyqgPOhE9Hg+ZW12M=;
	b=okDdIWnoksPATtvofw4mS7cO8uGj83ZAEOjwQ6oQLazpN3sw7q38a/FZ8fUCaIOV0RTb
	 91uA6XAHRu7Ftzn1gTrpfmupjR0oMDBtdkNSdKdxeNkFFRO+3QG4zX0hhQrQC8brTkPAr
	 VjF6aFnoU9vk362Va/4iqDNj6pg/7s5KzxtK+dz8rXQdZSsVGjVZe1Q7C9DyIVK/qrGJX
	 fDvY/YriVEeihFp8pwnFRDRHqD/iylJB1N1f7LhUhb1oAGlHVFfsYTPpLaKAySyQQnTTx
	 UFKYjqhdCzF5LXGn0ikdlW0zG1/RF5nSTmu5Q1HKmf1ndxfTkP8ToYf5/a31JJ9nFBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OzahCEwQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKgl+GoE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD1D606A325
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FD1D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OzahCEwQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKgl+GoE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7Nv9J098270
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:01:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dovOz9rbqn29xKycUufg5zawpACyqgPOhE9Hg+ZW12M=; b=OzahCEwQHo9/XcbM
	ImGdg9NZsmPsO5t5JVqkhlBcjyaYXARCUEZT8VfUwOkuMHPcyPeroleJD4t1X7lx
	P250ju0K1UwodRfOSrHbrtgNQ60vOG1gjS6howcZBNQSYVpQvkHF4gY7y59/CDWp
	9jRIE2PTehP1KO6Hi5lHOV98yHyls78HjzG8KNP2r1748MV3ljtXopyokWxBlJUr
	7fjLtzLHRH8+NaV9xvXDzZBcPc9sMCah/Qj4O7ogw5UDAvaJ8Uu2vqjaUsQj5Qfs
	O7SurD2u+paFeLkSQuDvcAAYYjL8IKbDr1liwUp5ATVK8Cy9HvFPD2dJYA/0Qd6g
	dTuu4w==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqngguhj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:01:03 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dd7f7065so2580446d6.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900463; x=1797505263; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dovOz9rbqn29xKycUufg5zawpACyqgPOhE9Hg+ZW12M=;
        b=WKgl+GoEiU4nB2BgWh3pDij1P7lYeJZqTlqeitZ2tr85yAK0CyuU3ovjQqFtaRK9Hx
         SfrgAiIosT0mN08Myajqlj1S+aPPuPW2E10xmIhBAa7MvaZhsSXknxVyh5CMZ8v0C35L
         KQavHetoEYvkL69QINtZniv6IH2ENx74tqujQso1W8nuLaiPaBY8SJwDbY5OrbceUmKB
         BrL78wd9DESuZQnocg3F6pcob7Dqp/lzZuISbRcFQ9cDDpWemuMgWmLraFQ5sXVVYmrL
         rY1mR7c6A8uBFqXnQu0Qwt6uCjujV+UC1Mh+uFCD/R8sZoa4rFUat3GZki7tjpbcaoXX
         EZMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900463; x=1797505263;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dovOz9rbqn29xKycUufg5zawpACyqgPOhE9Hg+ZW12M=;
        b=abJLIpaMibZl2LnVlqYEsKk5UiVUZMMyGZsVxrdgRtIDluFlMgHIIiKo6glCFYxbcf
         S2fhYdbrMgnIwzNIw2l/nTyr8awNWn6DqUaQ1tha7dv+Ws1DW0G8awjbXfvJOHBcD9+i
         WrPMg8TojwJ+0uC9Bk0kMurld6aWgcKhRei3FIzkfS2gZYDiDk7or9I50kZmrJ0+cthQ
         60ZTuW/hMC+IDTJgU1y44sD2rjOWrODhWEvoqfyAftwcduWuHbHYJ2PrntRGwq+/2Krd
         gRXb+zXsNUd3D0Z5HyUhGGR4PEY8zELQ11lKQgjtQoECtqI2TDsjBDV+HpHAKdj9jT8v
         6e+g==
X-Forwarded-Encrypted: i=1; AL+hErGZffWLoFNx7vVPb1OM2GTVWgQzMdiXJtvhuRkjYYUPqhtYtkOdYEwzimAOfjV9wQACs/E5FlAC2SP3CGk+@vger.kernel.org
X-Gm-Message-State: AB4q+uEED3RicGFExr/MZuZBLq2nm2+gpPtD1huGuUfuj/f3NDiYXNIA
	f1G706iy2+r5Ukeg7KydxkxKvjF2KrMmXQBSbqDe9W5N22wSRUEQCisFAuswkch2Zs76/9EvXBY
	BZ9Ke2QUGCe4xQhJfwiRTmMawyu8GkMaKgW2HS+PPDVeLRmZ1c279oYUbzazQsWNIpHTgRsMLu+
	MD
X-Gm-Gg: AZFdTZfWFOmyP8Qiw0R7zXkfH9C7/N3JZ4u0vjH7EQ3+2H3WMx87Xk7XA1lAKQ0Zxft
	kEv8tgmQ7aOd0rYr6EK39pvrcksus/mR72MNPW2mJhVCQPyTmS06CoPU06odJEa92vnk+xEwv38
	ah/kMto4M26sDkttb/Q2q6PypL/KmtO18HmTg7yZcD39OUbJbBW+HmZmahJjOzzZ6mtDgB2gR0N
	em+nmn/WrtXLJm4YTw/al3z6TkZ1jbPXUvWXdtLeFcvnzabPQGCzS9NuNGkCtnWk5S48IlEhUyz
	JaNHLE7RuMMQ0MM7q9GeJKCkimuioX5M9k96OpY0vvMc2YtTi9SKVZI1KBgiWZQcfJzWwNOB/hv
	3z0oSXJUasKwxPx3ANje7s0lC/MiaUUgedzvL1OzjMDZ5HWroDQKfU4L+2lV1mz2gOEu1z6c=
X-Received: by 2002:a05:620a:a409:20b0:949:6fa5:1edf with SMTP id af79cd13be357-94ac93181cdmr655378985a.1.1796900463210;
        Thu, 10 Dec 2026 03:01:03 -0800 (PST)
X-Received: by 2002:a05:620a:a409:20b0:949:6fa5:1edf with SMTP id af79cd13be357-94ac93181cdmr655365785a.1.1796900462379;
        Thu, 10 Dec 2026 03:01:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e25416sm1642612a12.1.2026.12.10.03.00.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:01:00 -0800 (PST)
Message-ID: <c1a62cfc-4770-47a1-86e6-565699180645@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:00:56 +0100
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
Subject: Re: [PATCH 04/16] dmaengine: qcom: bam_dma: add the IPA BAM
 configuration
To: Nickolay Goppen <setotau@mainlining.org>, Alex Elder <elder@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, Sireesh Kodali <sireeshkodali1@gmail.com>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-4-b8c03d7f69d2@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-qcom-ipa2-support-v1-4-b8c03d7f69d2@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 5A0EvzkKUTniDethy1m9PY3aa-i7z3tl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXxrC7CYGQ9zC7
 SczJBEGxE+fFd4SfCxmBXhc7n6IBfKx+nFY3i2f3UDHf6oQOylEbMUoZcLUh1mepDjOQTnJ+qMx
 ob8X9OKg9by4jB2yKRHJGrR6jq9Ot7H+fc41FrqDdh4BuZ4lL/+FF6EjOTYq/vQaAcSdvuAoHln
 ukJeuOIPd7IQXYs3O0K1GTzJVty2sHPZWm4wBiMwJSWM+bGZ8GXMk8JvDTRLL+k1rQBP8b0dI8N
 PGwVhhfUoiAQ515BMDLiE9LM6/ND7l07ChQWQik5cdv+APEoUtxTIeNJZKcmdZmfOcpyrBfV1Vq
 12AgaMA1R4qLP7XiltGZtH6zDrewTW+EeHZPHZ0Y6AXiLF/+jM/q+pkpfBq1+90Ke6xCwmzLQF9
 HaRXqlcoyD2ot7X50MiPEdhFHn9b1nCx8MA9y/R4w98v/ZNXTgYLC2mkyvuN7UjbQT6lT7uw03B
 Axx3fJ2+U6lcdPbTGug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX30Ufzmmz4lTO
 dhOrmYrU8zSpUiLHAxiQOD++2zeiSQ4z/uSYALPRcDlOvEpRBiKg2EwnsyuGcBSD0eEQvLqUzeg
 ynl5LgBBsIBZ5SF+0q4Hcr8ENfdn1g8=
X-Proofpoint-GUID: 5A0EvzkKUTniDethy1m9PY3aa-i7z3tl
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1a866f cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=U0ELG4yGjlUdYSH6GLEA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

On 12/7/26 1:46 PM, Nickolay Goppen wrote:
> IPA v2.x uses BAM as its DMA transport, with the IPA BAM instance
> configured the way the downstream SPS driver configures it: all
> workarounds except BAM_FULL_PIPE, no local clock gating, and no
> cache-miss error responses or cancelled-writeback messages.
> 
> Add a "qcom,ipa-bam" device tree property selecting that configuration,
> plus "qcom,event-threshold" and "qcom,desc-threshold" properties for

I've only skimmed through this briefly, but that sounds like something
that the DMA client should configure through some runtime API

Konrad
