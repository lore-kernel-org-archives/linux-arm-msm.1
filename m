Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648906;
	b=u1vbjrgtkNPfGRs+WAJYwl5w3v3RSe/Zpk+WHpBK+u35T4CTV6a68PLWw9KIAb8lqVbC
	 VIkTU3hsgBzWZcj4WW0+qlXReSAkNG8WkSFkEcifQ0Im5F3vLy2S7sojgoKOfQ0LPqLXz
	 KULQrmF5pZViizIUDK2mwfVjV2abvprzvAkyvbb2fiYWCycXQHlkSA5wE+skooE8HAFS2
	 M2zAXJde/lRAYW6kW9j6bmGvMc9dxCk4JBb9YhlmzIR7f/ettBF/Nh7KikA/7z9qsn/rh
	 fGo1KWFMxlvwJSsb2WG620VVBs0mH8+OT62P40fihfp3VDeMGdT09j2CI2PUC6QjPig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4Nkis4voj8+4FTJfd5/LFnUMpF8TGDY6YuYtB8AR+Nw=;
	b=Sy8pJJIFc92Grpl+xejsZhct1nyvj35mbxM6ewvtULbBqoD7GlQBqc61DUrGlTTRj83J
	 gHWFV3C24mjoHovtemlu7HUglvZf6mvub1PhNt718wi++xu8IiHv5fmRhRxx1FSYPgVJK
	 Ruxd+FthwG8RPSBRlPwuiQEUo8nUr0RLaSkahl6uMXLa3J+EJ44iDLDs2s5/15xIy2y0h
	 jBOvEIPjXsqvDcUqnnWkuaoaXGYB5q9P0WzOCYODRFXCCxzKrlIe1yh6yyNdWPK2RqY+E
	 Il9RuJBLDRajSiqZRKF9Q1r2wtQHX+2NET/sXQ2a9zrMg02zROpVYBDNiqsocT8IH1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XwL3A2gI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ChGAIGDE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633B7606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 13:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 633B7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XwL3A2gI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ChGAIGDE
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7CxdqC1751392
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 13:08:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4Nkis4voj8+4FTJfd5/LFnUMpF8TGDY6YuYtB8AR+Nw=; b=XwL3A2gI/+4QDB2/
	WlC4k/+wbvm4TwgVjQvkkQtnlN+sNw6RrdNjsTwiQc2ZWdKMZ8C1xIBWRVNHaO+N
	2IFvzy228xx8XJJ+wLTcJFKLvzfXn7uZMk/kBT9VYtHHcPC6Bx764DmSOahEz7d2
	l/49jI6FeJLwfc5owD5sYGttJQPz3CXqEz39hZK4jJtS5FpmU40Ef7YX50lr0WEw
	pUvVh9+y3NWN4qRsv+2/deXJ23hz5wkq7a9/4TCdv2Vud1Zl8D2RMkDGK2ijL0Sb
	s6V+ue6zA8vB7hagLnsl5gcnuVsdKGmvKvqG/QITThrAZPUcgZ7qdOP8two9nyLY
	8rr8tw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vr11f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 13:08:24 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99edaa71f8fso54450241.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 05:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796648903; x=1797253703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Nkis4voj8+4FTJfd5/LFnUMpF8TGDY6YuYtB8AR+Nw=;
        b=ChGAIGDEzlLq0TBxmFrs3cMVd6bcDGwpIX7du5XSJlaym/lf1sIIEvUIMAyGwoNhI3
         tDKHdy+zinOcLy8m9hL0u68k2vxX3ylbUuqXQCU2kTnBBfHzDV9QLKjDmWOiyHWaoWGV
         CiVYGe8etpvNUpH5ZvE88Dczq3rly7zkAu8Yg/IK6f7R5UyP+tsdkzvGuZV+Fz6dp8S5
         sIizHGPQkbOMBfViORZZR1xNQcTJwpwb1CLKwRpHCwcqNSIes3gN+H7VL1bpVuCMcqML
         bFWX6nHkpGccR+iOj74cSYOegTyhb1RgZqN6eHWCM7iSSHuM0910WsuumHKExAaW79JP
         HWGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648903; x=1797253703;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Nkis4voj8+4FTJfd5/LFnUMpF8TGDY6YuYtB8AR+Nw=;
        b=NP60OXYTV4eQozYarJYDJQErCYixOCFXHJWdmY3rr+nus/RwdwPqbF9VarkadR2uw1
         wdnmQfFfbuc1ryV1fWivgiBNDFUxhJ8XqeaGkbqSymNXdfnmCQiOHfkQUoKZukK/17Sq
         LwLYHA7owQ+/fUeUzix/tzvLHcUvunDgY+s4teEv3crkf1KXn3QcDBbxpiQZt+8s+N/M
         e5TUvjL1KS/yrUoRfWM9TqmMenHclnpZFICx1QJ7777alRO6wxcczLF40/dWFP7YfC+p
         mbW0SK627ounndrJfrgTNjJHvIlq21N5my1Lpa+jtBfODLhmSkOta+Cr043yyK2W11v5
         xWXg==
X-Forwarded-Encrypted: i=1; AL+hErF+NZ/3+2pAt2R8oQuztA80h9mvWMQd+w42Zbeb+nG3sfRz4Q1KE7osBV5uJbA0HyXxfeYGWX5Z9SRNN4ee@vger.kernel.org
X-Gm-Message-State: APuU4Z+d7DlvPrpNgSwjIkME7D4dUoVMPNjrIKYUMs806V+mEY6JiMlI
	5nV3EBCpPY+S1qFdlIrm9GYCiulvXu00+ltnykK7re+yUKnlUIvBw3Y0crsoTx9l0bO14XFrlA8
	e1BE7wX2EjN2+aRyQcsidJ8Jd7xKHkR3mScryxNMyZ9Wp2qypeayV5nooV+q7tmlKrAWi
X-Gm-Gg: AZFdTZeIEGocexx7+rX2LR3oHj548KtZhtWM/OdX//VJ4CkabezST1pcWzx24ER2JiX
	P80Z6Hcg2TgudclQRvsASMpfN1PSzwct/EMRNpxEkOzJCbBhz4Kabwoj8QptuR5Iysf5RZDOTp3
	5HripC6+HtzD+zC/zIbkRG9zgeBfaJCCpt3+qK+/j1Xybi1MMZoxM1rUfwRdA4uAj4yqMSW9flg
	3cmWl3MCNJ/4ljlJAKxYZ8yOOlHP7ISin/N+PSnAOGqsC4auMmZRlGkTshd6gE4EF+B3KAuK/Te
	KSmJp73JqLAR0aze5wXU6vYvF2RHU5Kmpt8eoAetZm1ydyG3GFzj56Rkki7er+kDQqL+us2pmUE
	PhVOx7x23XfqRRttZOFxcIKTO8wRpubQoG/9Q8yQFwxW3f2gXSgdANu4hOt1xEXJoblM2dA==
X-Received: by 2002:ac5:c00b:0:10b0:5f0:98f:b8d3 with SMTP id 71dfb90a1353d-5f026319eccmr4484870e0c.1.1796648903468;
        Mon, 07 Dec 2026 05:08:23 -0800 (PST)
X-Received: by 2002:ac5:c00b:0:10b0:5f0:98f:b8d3 with SMTP id 71dfb90a1353d-5f026319eccmr4484840e0c.1.1796648902994;
        Mon, 07 Dec 2026 05:08:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5271778b86sm342506766b.58.2026.12.07.05.08.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 05:08:22 -0800 (PST)
Message-ID: <5af63cd1-031f-415f-bec7-af9866718111@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:08:19 +0100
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
Subject: Re: [PATCH 02/16] net: ipa: refactor GSI code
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
        devicetree@vger.kernel.org, Vladimir Lypak <vladimir.lypak@gmail.com>,
        Sireesh Kodali <sireeshkodali1@gmail.com>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-2-b8c03d7f69d2@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-qcom-ipa2-support-v1-2-b8c03d7f69d2@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b16afc8 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=OuZLqq7tAAAA:8 a=Om024kZWvubvkG7QvgIA:9
 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX50KQ+HhZi3D4
 2+Ofe5/fkFRqNbcpwK/YdxEv0zqgY3EmRT7TKOE5fUHsInzBnIihGPGvfbAfoeJqAdMZwhmu9m8
 TcCogLVU0rHYu8TEFaUjtOzn2hoKJAsZR3Mht2EcldWaV7NbsFsUEivrY171hPcVOBl/WP+06qM
 vsAke6uV5EU0RMw0KyPdRnaNcCkltUxERwmpHz5guGfmnU5gm6fXUiQ6n7O0vYasftAL2+gMPjM
 7kx43aeuzCNJJ4Q8G8Nvwg9RLYWcQF36bVKyqT8B9iZojd1DcQi+iAv78L2FnC3S6Zr67smF3XV
 tygLaKqAl/rolH5KwKp7JU8OmbgbxcX6tWwhNLHRz9d2QtI9XvBD/P8f6tbsseJTJ5BxUe+yDcb
 kx5U6N6q7z+iu+VjvGANYlp5sa8s4cnJgAx1C+0YQ8v4EQHRZif3XKoRJbIaGs8cyWe4LLUxg5t
 QRdIadl7mZw2bx10C0Q==
X-Proofpoint-GUID: Nudbln65qfbfTIskEHIodm0R8RhNxFvQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX+SRsOCX7mobg
 B7zHb1tj8BFPnfQmOS+J7hGKRMzuc1Vnyt0kHEsRIEbwAfwLiwP4CgH0FHk2kv1LlHzdjxwbdjc
 9d3OCeX4Ym3F/WxFzjo+ZBlkj/Pt+tM=
X-Proofpoint-ORIG-GUID: Nudbln65qfbfTIskEHIodm0R8RhNxFvQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070042

On 12/7/26 1:46 PM, Nickolay Goppen wrote:
> Co-developed-by: Vladimir Lypak <vladimir.lypak@gmail.com>
> Signed-off-by: Vladimir Lypak <vladimir.lypak@gmail.com>
> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---
>  drivers/net/ipa/Makefile                           |   2 +-
>  drivers/net/ipa/gsi.c                              | 319 +++++++++++----------
>  drivers/net/ipa/gsi_reg.c                          |  12 +-
>  drivers/net/ipa/gsi_reg.h                          |   8 +-
>  drivers/net/ipa/ipa.h                              |   6 +-
>  drivers/net/ipa/ipa_cmd.c                          |  78 ++---
>  drivers/net/ipa/ipa_cmd.h                          |  20 +-
>  drivers/net/ipa/{gsi.h => ipa_dma.h}               | 183 ++++++++----
>  .../net/ipa/{gsi_private.h => ipa_dma_private.h}   |  61 ++--
>  drivers/net/ipa/ipa_endpoint.c                     |  74 ++---
>  drivers/net/ipa/ipa_endpoint.h                     |   6 +-
>  drivers/net/ipa/ipa_gsi.c                          |  18 +-
>  drivers/net/ipa/ipa_gsi.h                          |  12 +-
>  drivers/net/ipa/ipa_main.c                         |  16 +-
>  drivers/net/ipa/ipa_mem.c                          |  14 +-
>  drivers/net/ipa/ipa_power.c                        |   4 +-
>  drivers/net/ipa/ipa_table.c                        |  28 +-
>  drivers/net/ipa/{gsi_trans.c => ipa_trans.c}       | 185 ++++++------
>  drivers/net/ipa/{gsi_trans.h => ipa_trans.h}       |  89 +++---
>  19 files changed, 632 insertions(+), 503 deletions(-)

A 1000+ lines of diff with no commit message doesn't spark
confidence. Please describe follow the obligatory:

https://docs.kernel.org/process/submitting-patches.html#describe-your-changeslore

and if possible, split up this commit into smaller, more
digestible chunks

Konrad
