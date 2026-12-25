Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176596;
	b=ztsYwJ/1WLxcBJZM5f7xOa/+e8J44UkN05+EzK/lypHdL6WmpBHYmSJMnkH4ehUJ+dF6
	 dggy/pW3lopkFXGqXamyw+qloFB9tqYRFuLMbmSl7yLACHpbeIQs1gnJ1YAgV6NtSsvt1
	 K0/rihs07l37LTJ6QXtnej1CvdBZCoDcePk88VcoQ/qNFsi5Njhjso9Oqawkh8eh9Wx2v
	 TDMeDGzDFZ4c44EwjTQn9ULmXVqAveVLEzr0hywPS+fM0UqpoZlay97M5mdUptQK2ZlI5
	 3NbtgaXFzfPgyq6Tzy11iIBlLhOWc+OcvKmpP4UsrWsXjcBm/nafEPdCA5x5Du3mfog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XaNMq2YeudOTWHf4wQJKiFl73vwEQber8qYuiM8lE9A=;
	b=L15yD9bm7ZRBawqUame7D8HZ+CZVfTKGDHNY296XuNjYdkZ5UBx82aWc88JxvEYtPoQV
	 GhWv8xG59v52msIOs4BGZfOvODQHGiOrYhm+77ImqXBEe8sGBjeKgk/FkmXr2kVMj8A9L
	 7h3Vku0W/6Jrq5TzB26WOobR6EfYIMc4iMbWncSI+Jiza/gMuEe+twRtODhSLJqX+l2MF
	 tAK/LexYIaGu6v8HCU57dfSMR5FeG1+HUQB//fjCbC6NR457KAvtlzoMlpbKjGD4tePTJ
	 p9wjwUh86QfPndr0EeN7OTrBQ0+0JfZKxyfYjL6Ws3Pq17i+M+QcGrwCRLwPytfIjDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GuqCfgHz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ki1HyZwC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76494606A320
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 05:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76494606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GuqCfgHz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ki1HyZwC
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41i2D418575
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 05:29:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=XaNMq2YeudOTWHf4wQJKiFl73vwEQber8qYuiM8lE9A=; b=Gu
	qCfgHz1DnajqOLCo5oBM4nDA7RsZUJYBbnmlclsVopeS1zAcza7A0h0ZZl7Kqk78
	na9LRk2LaMyczbATnaKFhfO8Eor2uQiUDRLC2d5RRKIW7xNSv4Vib+72hWyNwBtl
	uRoyMNGQbtBOiAV2bhDj5Rp7puSYbsYGE397sRgjYtCzR9ii+LIuGU8JOQ249Drj
	qGuqlKnTjSdZ98HHGguYBcsYh92xcxiunFCQi1T6OcAaRsdZu+f3IJOa9VTR3px8
	WiFahqXslcPaoldCjXdTPMBWjhrs7Sm8YE0ybloqxq03l8nHHu5aoFtY0KuUNQMU
	3C44ylp2MXAT667DXQ8Q==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndjg6p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 05:29:54 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b91aeede32so31689797b3.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 21:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798176594; x=1798781394; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XaNMq2YeudOTWHf4wQJKiFl73vwEQber8qYuiM8lE9A=;
        b=ki1HyZwCwTxvQD5wl9wois+1AvlqvcbyVVRRsd0GG+dlJz2AV0kpd/6Yh3uVEZ3/T4
         FtntRrgIUexyphw0c9wOUzPABM9jvWQoVQ8P2uy4KtJEcu9bqGZgu71T/v+X1xnMx0sH
         DejJVXdzQQpGia+T/WX5RQ4Pj7iEdR1L7hWUY34Q5zGrZcJp+eE9y30+ldE+YAOJUt41
         5CLw8B/D4dXBiNcq9s1jrR/6gp5ZyuUn63BKk6bAaj63bhCHRugeyBlg16RUoC5Y7/Ux
         8Dj9Kwk394SGjwcHiKv4TAxEEr74j92VasXpL2l9P4WgaipMtlZ/RgtDx32o2NElX782
         KOWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798176594; x=1798781394;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XaNMq2YeudOTWHf4wQJKiFl73vwEQber8qYuiM8lE9A=;
        b=uNuICxZB4iqcsgMqTi3HAYC2i5RX2DXlAseM/Bif3Z1tsoejmPhuet/yoWVpC3bYZA
         WIMn4oVgqf8YaRsNHp2jf9+Ekl3ASmqqDlzPaNRfX6eUC8XipL2Sj6Kqe5mXHxRGWO3o
         8/XZiCW+9sG4LRLT/DfaRxB0/KajkzPIMILR12StNtKHNlNW3eTsE00GlJKLreeqH/KT
         ZtfzQOakc1rPvtXLjztv+fndKZ4HFWzxR4whIRYDMY+/AO+vihhYku4Az8NEjxGHRCQ/
         kifElsItYM2/szLb9GZgJiOAzzCWeNYxwdcaVbpNrl6ys3eT8DTQt5HaX/WJJUogpqpm
         a+TA==
X-Forwarded-Encrypted: i=1; AL+hErGvNFFeHYBQPFCjYv0H0YX+MToR6H5QbmRy7ySgwVD6URYY+h02mJq8V3TGzY2A+4tBZc7QXWD5zx29FEDf@vger.kernel.org
X-Gm-Message-State: AB4q+uGNZpyEFnIg1xKWA53YQVbEFaOX3KO5s1O4noLUvaGZs7r3m1rz
	f5d6UhJzJtG6SQJLq3RJqFj35fQXqh/hb+eFGBQv0T+dLi0kJDowemw11/LvkljC0raTry7CskG
	piNpkZQQWrLN/RhlxfWj6nIp5wjpBzoMBF6e9RwCOqmvIQe+61DsCrGf/C5JU6j2eGHDV
X-Gm-Gg: AZFdTZeW+M4MEWoIskojQQ0SAswbKS7twwKs4WU9Ql9HePFEX2EYDf3+yiKZoT/cxAr
	Mn3ygnIhhJr6/86hmMcHclrboTGDVcpQ9NWpdn/O0IZA0WzlTOa14XLkqcDWcRO6OoagilgZvzm
	vI0BG2rXSYBpA66zEiDp+ZziNKNyCCg8UGtMj4X0veMY04lTyJ/T/ncpmRKUfpoJNCDziZREPqY
	UREKNMehcyCk3LFys5seE0UGQL/UunKe+E5miHZBniXmRFwhFTwxr9MqNOrzxOMyuqp9IdT+m/j
	yMf0ZpWEnyYstU5c8/1RWKtZgoGwbKZeuwP1+N2iz7WN+01xFmn2T59mrOwDH1NI2eC8dAXpvsx
	jkcTWz9Ncif5hUNdknTukNaeSu0wH58k/YjizpKpSDEJvFtSv+oiyo5ISoOsPUr+Cg7N/CWVaLO
	m+shu8/Q2uiDZ3f96AQ/vUrGGiQcSYOpoMgg3mzHdF1nSabVgs9rBvlMY=
X-Received: by 2002:a05:690e:12cd:b0:682:418:4207 with SMTP id 956f58d0204a3-6820eb44feemr4095909d50.51.1798176593616;
        Thu, 24 Dec 2026 21:29:53 -0800 (PST)
X-Received: by 2002:a05:690e:12cd:b0:682:418:4207 with SMTP id 956f58d0204a3-6820eb44feemr4095898d50.51.1798176593046;
        Thu, 24 Dec 2026 21:29:53 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681ee1bb648sm7097036d50.12.2026.12.24.21.29.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:29:52 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 16/17] arm64: dts: qcom: maili: Add GPU cooling
In-Reply-To: <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com> <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 00:29:49 -0500
Message-ID: <179817658984.88008.7536500238491000394@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAyMSBTYWx0ZWRfX2jQM4E4Aa+24
 vwzDkANKDr8KZ9gAIih5NcVowbzRRrBqgExp2RR3UBn6AMBYdi8VLdYExmmRPt4XhrZ2UebLUVM
 gNRcrBui0k0MkADkKKhY/YQELtUJmpI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAyMSBTYWx0ZWRfX6rAXE/d4PzPd
 g66lHNMJgPtxYhr9+67IZTJH473lR8v8H4ejbWE6QDEe6Wv7vTxr/xmclaoW8MleTCmPotvjLRh
 deRK1q59CZcL9nWo4ppqrI3KfmGsNoaP1h7dnVlqBH1JUTuQ3q2+e7979te5MzEtCQKiJR1Tyhr
 hryq0fLfc135vP7QbqveDvopyOebOU5nr7kGseHgjinekMi8J5OYQGLWuqqpE6Co/u5O/ZePckY
 1s2URCKB2xJOeIk2Pp4G+btpKCukiIHXV3yn2pttxB/LATRHarovEfG58Huvb7+HHl+rJYJzmiL
 bIW9S2/Fwvpc9EuXvh58ew0rW9dAtvrkGw5+L3JZCHYEs4Zfc4p1e2eyaiYoDTrBGh4MOSjPpUE
 agdWCUFKhAldN8D8iu1C3HxKwGj9yxO7xYcIAAjK1Ew0M/u5Hme+ExHpOSnAKdxJ7cLIA8UK9Lf
 9uAEATCaYUZGbmQPfSA==
X-Proofpoint-GUID: jE3TGiA1dFGDuFKXvUK6VmZ7_pzktwW_
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2dff52 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=6jbKIeu7AAAA:8
 a=EUspDBNiAAAA:8 a=fR5yhG-y66bDnAyuGj4A:9 a=WgItmB6HBUc_1uVUp3mg:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-ORIG-GUID: jE3TGiA1dFGDuFKXvUK6VmZ7_pzktwW_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250021
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

On Tue, Dec 15, 2026 at 07:00:41PM +0530, Akhil P Oommen wrote:
> [...]
> Unlike the CPU, the GPU does not throttle its speed
> automatically when it reaches high temperatures.

Without this the Maili MTP shuts down under GPU load [1], with it the
GPU throttles and the board stays up [2].

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>

[1] https://lava.infra.foundries.io/scheduler/job/749763#L24303
[2] https://lava.infra.foundries.io/scheduler/job/750723#L2885
