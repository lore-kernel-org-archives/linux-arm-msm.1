Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803901;
	b=ZJBhud+JCORYZSSfg5fkeOXc0wrSXbpxJ0rsa7pz+l+j6cnN8CcAlO4Sh2OYbj0jJjmn
	 05kihdOnYuroFnAbyOP/9k3lF99KssOVh2gQYOoVW7oSh0DetEQ++ylJFgMFFNQ8V0akJ
	 +y1au+UqItPEVWQtcKFUniJXL0fdw26dPanGibTc3qKdmqRMDE4Y/sjVtGqAGxfXevW+S
	 ebozXg5y+oDJp/FiYVyZhU0hoieGhIi05lPPyNrVlfHjgZ/WF5A1TunTE56yyr3mjLyqs
	 lG/aZ23QX5pCbIRd8iZ+SSjk4ywuLSsH7KWHDufNHvPGKaLkG9Po/JOvcFGoWxrQwxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8DVjcG17SojzeQegADGZCL87GNynx7y4JxRvuYjsvPs=;
	b=W6ebXSkzezyOGEXZDxlEOdRoxADzavs/EXSwLUSDgSklSxshO4qNonSTzzi1wwuah272
	 YhPyLOsI5wY2HAFQ517Ec/Chd38KnYd0xRX0hN76zfr0BONgb8ocH7Ts1l8kkWQxzflqF
	 I7LfLVQI41Nvg6AHRr4c3Y1QcSEV03JS3/CmkIqkPmDO66JLwJFTPuROSAa6ACdhaMQT5
	 JtcKLR0F84s94OPM3RIiOlpjKaqHlCx5hwd3+CZO7vd708MFH087nuBnTX1I7+Lhsf255
	 76s06K+HZux3zcRZwlM7mC8lB/pWn05dhVzMVcI8ih77JwHn7OH4AEn+2Pm1S4E1Prw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n4u7IEqF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Db+BGPzc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 102C1606A33B
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 08:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 102C1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n4u7IEqF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Db+BGPzc
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aH9V1467429
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 08:11:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8DVjcG17SojzeQegADGZCL87GNynx7y4JxRvuYjsvPs=; b=n4u7IEqFi968QSDl
	9qeXVV/BQdyHCMB2JRGk1TWf2sat9+V5vWPNV69FALX/700BQr+LSp0Q/vefcqu1
	Am0UR7TXTN+zpiZZWUGo+R0N0NiESysSRd2mvBvzFfOdHQCmbPiUB0Mm6t+8sCQg
	Cz9azmc+N44lOj1YwRbYdOLY+OPDqPsuESwWnIf82KWaqqGx9owhImLZiisrXG05
	rWQfbTA8ZXy1s7xHYii++c3v0qBwS8YTnVbjYaTB67gA8gLcp3v9JrBA91k9I4B1
	9PhhCRjFfFWjhzyTNBOOD5bM6C8vRg8LmkELljwn0OYVCYm8eALG7ajjGHeoq6MQ
	7JJrPg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererackp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:11:39 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1373701cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 00:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796803898; x=1797408698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8DVjcG17SojzeQegADGZCL87GNynx7y4JxRvuYjsvPs=;
        b=Db+BGPzcz8cHwtZOFhhiKviBBk0Sosx8Y7Xb2rOmFIAJMpBTtPTniVD12Ap0+6Tnxj
         z5cgnXSu8DNvzM342q/W9S2mhERIA/VmTyk2Kw4z3NVZSgiuXUDAizXrwB9WqZh4lvs4
         ZSzW6tfJ9k0qDgKytj8gP55jMr0b7Bs2o3+WGiOG0l0t91otblXoT7Tt/A/93GgPQe7f
         qi1EK6hEjgZweGRjoGOGc2R6LnAQjQLCzjjr0BQegNk7+8X4e20IQs29rjl3Rq7hhzRZ
         Fm5WIPjLfIU/U/8I4YEBq1iWUbT/IOr53x3z3z5kgjz2Sc/A6UvYqIj4CM1jAYtaawjr
         T88A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803898; x=1797408698;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8DVjcG17SojzeQegADGZCL87GNynx7y4JxRvuYjsvPs=;
        b=CoOuR0WPi8XNROjWFCENCqsn8IwDZnINShbR115+Pzcm8a6GdYvW8CaeKO5ISQSh6h
         eiZ7OJ0ETbOEuQulOBHQeXVxtC+GG9561bVQ2384wIwb8StQ71qOWPwT0dKHBm1p+X5J
         eDGPOVvAx+VVN5KRIL9Pn0ypY7/D47uGX0enfYhoyJDC/VZwryC7ecQQ//QDPZWoeIoo
         Tid/zhsZNppidr6x4ex3f5KBoHt/ZHKMwrQrFosNkGCe1zFbx2+Hz51V0Bck3k3BdTPi
         V8zpmB/04KN2wqvjDJsj5Y5k9VLqQxQJGC26isz75YGd1hQl/DHmys/8M7mU/JkgKjmJ
         Zw0A==
X-Gm-Message-State: APuU4Z+CUuSreePLYdvnFp/5HCsVEE4mNbQ/7Ar9vbBVHk4+YPN8FBTu
	UyXmnysv2OIT+5AuyM82SIZYJsDYXFSFMLncgW2umJRBH38eu7Se0t9yIkom3YtFXnwEu/OGOXr
	bels2a5GHlXLoJ2Gs0O+GaSasx3RNmyXOiYXdtXmM/XUnz/F54Rzk3Z/t+LjzKY7NVjP7YRix5f
	r7
X-Gm-Gg: AZFdTZcwud4tgo+fGcYHs3yXmv2ODvKWs76wErQXGhMXuXwI4DmJUl8QsQm6Uh49hTA
	QF6l55DvqN9ENtWeUTVhd+wSQvFMksi8GgoK7kuxB1q/jwStyfgZZDZc2w6eLjSIURHp9r1sery
	0WMhsb162qVh7jSCI64vcJJ07nAIHw1aW3rd1x/FZjYuKdfKTNnYxnPXvQXTEPbqHzt1qAzbWhP
	/nPSHTFfQssKRxWe5GGAh3H4gvUdWihTHDvwR8dzP6fi9+9Rfhr7lP+QOwpSpTMIvD1w6Kh9L81
	UqR0Q/IF1csF2VV4T9Rqu+Nzf0BkhzKvmeNYfotWZjDn3hiOo4GHEzn4POBglR6yspJcL0H32LE
	bbiliFlqvs26hvLfRnFJDanUAy3WJp5Lb3q7l3RxesyWwrQDn6Fp5vHUiXXvGAxQpYQQ7cw==
X-Received: by 2002:a05:622b:298:20b0:55d:3123:cc62 with SMTP id d75a77b69052e-55e84fa7380mr5272101cf.1.1796803898065;
        Wed, 09 Dec 2026 00:11:38 -0800 (PST)
X-Received: by 2002:a05:622b:298:20b0:55d:3123:cc62 with SMTP id d75a77b69052e-55e84fa7380mr5271831cf.1.1796803897484;
        Wed, 09 Dec 2026 00:11:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8543sm58427566b.45.2026.12.09.00.11.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:11:36 -0800 (PST)
Message-ID: <b6150061-3333-4e65-832a-053cce744576@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:11:35 +0100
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
Subject: Re: [PATCH] soc: qcom: smsm: propagate -EPROBE_DEFER from
 smsm_parse_mbox()
To: devopenm@proton.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208-b4-smsm-probe-defer-v1-1-617956f59a78@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-b4-smsm-probe-defer-v1-1-617956f59a78@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfX2RToQ/SFMcyL
 IsxmbhThUmUowpBF3BPhFBUgx50SqgNCkDLUtLSB4uv32Khvbv2p4gQxG+0ojw9K4WWX5aq3GaL
 omY9yHPZ/80qy9vk1cug9qxaGGD2ItX0SUDeJFEszEVUCgWl2E6tDHdJ1fftlBoVyXAWUSL6cpc
 H0Yb6F819JjEL4RRj5i86A3aSL1RZV0n7ef0HH+RJVqSlQN0sXNF9uPrNHTCAYhDoxjpw++Hlem
 D9MxvH1Zu4sEh2IyNzBw9arDIBB+H5Umhzb6YGWY1OQpjOemJ3iaJBzLwnqSVpDgTIVh95dPxci
 LCGpcqm5AsK/p+mqDizRWNZD50bFI+rGD41uJI9CHkGw3E3We3SMtUSsAwCz/8TAHQemk2taaBX
 vJQe+Gn8XZiN140oNF9p6y/d3aPA0JafvcajueFeVJPZNqQRDlY122i5km8p8wKCPTciPZtQKDL
 etNpuB/D5gt6fLmC33Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfX/98f9pBFLQKE
 geaDeQcPBL3Fzz6ghOPUsjiv4jh0cK3Q8siTzbeFg2GiavvaR9Lp5Cr0viYgxWs/ZNkTst8AJXW
 p8HxDm+RoON5ARLmnsBm+MXQ/aa6o3A=
X-Proofpoint-ORIG-GUID: VhYayDxUM1x1y9ZJoWz14lgCNHnxge92
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b190d3b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=Knk3v0qlAAAA:8 a=kVJvMqmyPfe_a6O7PsUA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-GUID: VhYayDxUM1x1y9ZJoWz14lgCNHnxge92
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090029

On 12/8/26 8:27 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> When an smsm DT node specifies a sparse mboxes list containing a mix of
> empty phandles and valid mailbox cells (for example,
> mboxes = <0>, <&apcs1 13>, <0>, <&apcs1 19>), fw_devlink skips creating
> a supplier link for the mailbox controller. qcom-smsm can therefore
> probe before the mailbox controller is ready, causing smsm_parse_mbox()
> to return -EPROBE_DEFER.
> 
> Because qcom_smsm_probe() only checks for !ret and unconditionally falls
> back to smsm_parse_ipc(), which returns 0 when no qcom,ipc-%d property
> exists, -EPROBE_DEFER is silently ignored and hosts[id].mbox_chan stays
> NULL. Propagate -EPROBE_DEFER to the driver core so qcom-smsm reprobes
> once the mailbox controller has bound.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

https://lore.kernel.org/linux-arm-msm/20261203-smsm-null-mbox-v2-0-b4b6e224b127@atlr-engineering.com/

Konrad
