Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994598;
	b=l0CGi+6Vb1MhtWSCmKec+6GPbTBKOG/reuF4F1xUFx2ucwkyJMVqhj48O4aoT3nhH98y
	 6V9+GrZ/2q79K99pLTGTpqeln5NwckiOiGxN71BX4Jpxfq4ho3nYGMonWy1UvVUpb7t5H
	 AlqRp6uJajwxuyGUKD78ZaHB48G/0E7uUQzzg+abGLWe7eF1tYHKCHgKOeUt2XZdKhkr1
	 s+NF8hscqxlkDJA7grq5L98SqB7+SUKhOGCeILycqcX9h8yc6tw1kbXFQoqDVO9Y2tmz2
	 dBxj8JZ90wuQJ0wmivT3j8vlLIp9mdnYhXcLTwWcH6eWp+MVPJ/PhpEAhPhx4vB37WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994598;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ou7qGHJTAlnzWhU2ntTu5bbhI6cfIFPJU7z9k1mAE6I=;
	b=sojlzftD+bUij8hU/FBADEiKKy29Y82n1bacuJnxlF2+aIjEHHjWPkR/mnsC46InHTDK
	 jV3xlHIjzSot3McAMtK3XkkoI8XXz8FICMmQiYzOdY7lPgcAyb7dC0BMLQmtbDCbbetDF
	 hPp83IlsFWvkddPx4utZfub6E3C+lscBnEISOgKg7XVwiKfe++J0SkcnZKH6L7hMLQ3kJ
	 ITZijks7vX+c4ERYt3PVLL3ePE7/j0siOVt3TQ9Z2woPYwL+DZuLvpKNfNEDp6TN9NQAk
	 +xy3EcKnxGnp2hSA02cToXXSuMplBCRwriufsybQmthaS3akOJyprjWjn2MoDy6p18A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cebekWyz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KquFFYlX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C20D3606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C20D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cebekWyz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KquFFYlX
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pUsm2956602
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:09:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ou7qGHJTAlnzWhU2ntTu5bbhI6cfIFPJU7z9k1mAE6I=; b=cebekWyzCmXNGom0
	1hHOv2RRmMrT5EZJ9UAbsxa6aj535ttH7c8X6pNZTASiaXJ4D5+vXtlIqGlZvCDt
	dAhSYrxYMnz+lKx4t5aakyhM8RnREjWuItAkXqWi2Vm9IqwfP00PfFx1GsHmLE0C
	0zRWKvB1CE2IXMNJekl9faov9+JoXfubdVbePhlxIrcnYOCsd/79zr5tNs1HOPnL
	Nh+IFxXOrDaPB6XtLisvDj/OEQFb8f8Gj3jaUpg1iuCPzrbHWOlNj+PAKkoaZW96
	pJGiG8aWW2HLk7TmklfFkhsSnv8owZoN0XSA2ZsVuLQdNeWUzzeIw6Y0kZpnpmwZ
	AhWt3g==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw32pb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:09:56 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so20089137.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994596; x=1797599396; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ou7qGHJTAlnzWhU2ntTu5bbhI6cfIFPJU7z9k1mAE6I=;
        b=KquFFYlXlXAxqrzbs0Z/5XKGXvaaWrQ3Stq8yJAbKFd0qUfK1LcmWhzVnEcEoULJkT
         7RIsBgrk5vx7U+eXF7FW9um1ld0rAoJ46CEEof3vKK9p25efVZVfeNvqbbDcgSskfsaC
         akWzhOE4w0BcXJJftUz6mfei/1CL+Sdv2orddZegBl3VuF637KTzM5UX0jHiRT/lvK0h
         FUFDq6CYgFBTOErpDWe0R9UcyCw7iWeADlrc9/eW7LOTPn7HGy6QNGlaDb4dNCpYTv/b
         0E1Hc20+q8walPHTjZ6IovYubhPP5f1RnCcSnl+cyxa4PyZCYOnm+H8rwl5zET8dvLf5
         HfyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994596; x=1797599396;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ou7qGHJTAlnzWhU2ntTu5bbhI6cfIFPJU7z9k1mAE6I=;
        b=GYNm37IdlDyjKsm/1CBz5D99bkE0LaN3K07YowLEjoaVqHKLJZ4krjWgZ8yiNWpyaa
         Ty7w49vUkpeEC+NUo6RRtC8WXmp7oGyf3d4k6l3Q2w9Nj5u0mJ+SQxIqEo1lTxu7P4BM
         1hyny8iK9aIf3Rwkr0qso4r/Yo+Nt8iauj7PHYhpaevwHi63vPDvN/W/UceqNmCFRiIN
         71KmCfLnQIETxEzCHCB4qDVkGjVi1olD4GXbkX3hnZjVee9pJur8lw7oo1Zxc3qaBYkf
         ffdJ6R7XFRsQlV6PdohPFKcJq0lWJ77PwoHsf0sqhUAyhizRNNzBL1KxPFj/rP7lsPkF
         XwFA==
X-Forwarded-Encrypted: i=1; AL+hErEQZ+YNFrsq404Na3FO6b/vgt+tzbjwCZ9MSt3ry2VhFQExWD5WYk0oxzjSQx0b9nq8AKzGUP8fXNlbJehF@vger.kernel.org
X-Gm-Message-State: AB4q+uEc/WgeljGzGxVW2p3B3Y1Heq3XJpECBcfnqXBDv+0b3F6oJVuT
	PDgw7HbHxOASS1droEqOyvTPamH7ERDdCxd3SH2Ce3E4q9bJo37LAvHNA6ZI+Fkv3r20ewVQ2RJ
	A84icRV4kQtS2m+qmnSYlfibHd4vxQQgY2zQmWzmk79yUd4hjC784ixVjT4KmaQxLNm7p
X-Gm-Gg: AZFdTZdbmYfjHR4wnI5iWUzVHt6BRZg+qZq8kWK/M3+qZE65fASwmGNWtSYK1s2xW2x
	aTMZqSt8ihTZ9ktamztytXDTaQLviuj0jSOT594UGMKYlgTzoZzevc4mB0ER2jefHZXhxmMw6jU
	HYZue1mGZ8oqLDmWLRSoR/X9SUtiJ7FUUY16031M0msmIsSHdrWVDr7eJnFwFc3N4Educ5mZvRJ
	VOuKeGCNy+Pjrtdna35WyrLUCDSdsyPDzLTPX52uhVerSRdSmjo9gak6msYOcyE6/Zb2Y5FTAB0
	KA0CY6gCtBf0uvPl/Rar3g8F+qnyGZbElSaVz1V9QsdmhDxaHwcRPO2dmd1s5WNszT/W6DXmJRl
	3EtxVEVGG4QOAhu36SuJVcuVRqctGufAKgECZLnSoo2dbINzqIxqhZf5jH/Nz6gBaQ1dzHCs=
X-Received: by 2002:ac5:c003:0:20b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f0675d2b12mr1824175e0c.3.1796994595806;
        Fri, 11 Dec 2026 05:09:55 -0800 (PST)
X-Received: by 2002:ac5:c003:0:20b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f0675d2b12mr1824150e0c.3.1796994595341;
        Fri, 11 Dec 2026 05:09:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0ab1118sm79773066b.61.2026.12.11.05.09.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:09:54 -0800 (PST)
Message-ID: <651be4e0-e3c5-4fb8-a549-d862ea4076fd@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:09:52 +0100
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
Subject: Re: [PATCH] firmware: qcom_scm: Keep VMIDs >= 32 in the
 qcom_scm_assign_mem() bitmaps
To: =?UTF-8?B?UmFtw7NuIEplc8O6cyBNaXJhbmRh?= <ramonjesusmiranda@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Kalle Valo <kvalo@kernel.org>,
        Elliot Berman <quic_eberman@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209183521.320587-1-ramonjesusmiranda@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209183521.320587-1-ramonjesusmiranda@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX75y91WFTtjFg
 fkBx/NjFtiMT5i/1Ene8RHoD0Sp4B6M76EW0SZNHKYJiY0h+Q2/dWVahFLIQKJaA0jFf7uYAESU
 kDjxvSD0ndDT7lun1uql0c8J2/q1TVxW345FO0119XJzYxG1I3mrFbhFJPizIzLQGQ4seuOHYWr
 M5Ob1rvbEMFWqZTCHuBRPbiOGyo/cUuqQHhcjFYj+Vs4Rh2Wvb0IdwcLc2sGADP6SqpPLoHNMod
 TJFykFC413V6MWMazwcXtSmbS92EUwGYYhA4xHLDo52Ls8aDrYOVUD0EJQbIctgD6z9Tc5Di37f
 GXoIAzU+UtC9gPGnHJEw1j1KvbHrMeHH1aXLzJimCwUWkdza4TYZSL+PHtnwBSe5eHwNPFzxJIi
 DDAnNDVnOUvIU7vYE8Y8nPmMCXdfXEYxS93kVzqb7sy7uJXnfuEr15iUtpzwLOJ8mQDEHmTQ3x+
 g+sBfl8vMLl8+5tqy3g==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bf624 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=zWDqBrHRVChb4MYwvHkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: LXVcf9J_6kRODZ1vOKkBLC0SEszxHXUQ
X-Proofpoint-GUID: LXVcf9J_6kRODZ1vOKkBLC0SEszxHXUQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX65lQlJJlgh9q
 KXjpPo492vbGZ7iWgf/5vHavS8+Sj1MGyVl7jsdimAAsQCmEod4Xkti/OSblHT5x9AVPwj/KaZZ
 Nb2Agns56NlDkSFa/0YXzwgxatymmGY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110052

On 12/9/26 7:35 PM, Ramón Jesús Miranda wrote:
> Commit 968a26a07f75 ("firmware: qcom_scm: Use fixed width src vm
> bitmap") made the source VM bitmap a u64 so that VMIDs up to 63 can be
> used, but qcom_scm_assign_mem() still builds the new owner set in an
> int:
> 
> 	int next_vm;
> 	...
> 	next_vm |= BIT(newvm->vmid);
> 	...
> 	*srcvm = next_vm;
> 
> Any destination VMID >= 32 is dropped from the value returned through
> *srcvm. On arm64 BIT() is an unsigned long, so the bit is set in the
> expression and lost when it is stored in the int. A caller that later
> hands the memory back starts from a source set without that VMID, and
> TrustZone rejects the reverse assignment or the region stays with the
> remote VM. VMIDs above 31 are defined and used (for instance
> QCOM_SCM_VMID_ADSP_HEAP 0x25, QCOM_SCM_VMID_NAV 0x2b).
> 
> The source loop has the same problem on 32-bit builds, where
> BIT(b) for b >= 32 is undefined.
> 
> Use a u64 for the new owner set and BIT_ULL() for both bitmaps.
> 
> Seen on a Microsoft Surface Pro 11 (X1E80100) running Linux at EL2:
> assigning a memory region to VMID 0x39 succeeded in TrustZone but
> returned *srcvm == 0, so the region could not be assigned back.
> 
> The bug was found and the fix written with an AI coding assistant
> (Claude); the change has been running on that machine since
> 2026-11-27.
> 
> Fixes: 968a26a07f75 ("firmware: qcom_scm: Use fixed width src vm bitmap")
> Signed-off-by: Ramón Jesús Miranda <ramonjesusmiranda@gmail.com>
> ---

The diff looks good. Please ask your agent to pull the last 10000
emails from linux-arm-msm and adjust the commit message (paricularly
the verbosity) accordingly and send a v2

Konrad
