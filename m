Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922074;
	b=E+Zlf47/sGNp27ylBMiMGxqH+asuhCxrfYArsAqtF64ITSRNj1JEAdy3RZpes32Jlyhy
	 HsOLxXPtBhs1riCR3D4CNB9EeLziBss/yzGJvMpZOi3loFi2bi3c5L0BtdmMz0LgXjiig
	 aBQ1hHOFmFk2z1ULeBbb2iJDu2sACiRVINC/2sRAR97YXDyT0X1JP1x5zRR3bHRWnpDUl
	 gT+pbtxDrrJ3kR+poaRVocUQN2QAvr/vCQIHpiz21S91C4a55BZ/ReNvpidU0Y2fpSt7J
	 mxxztqgPwdVYwWyseTMbJfvLjIk/3OpOjW93d7mxyuWeg97uZ/HKXF9xP0ffTtBZfaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922074;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O6ZeE/FFLviBpLeODb4gNWwDfePJDM7w68S88RnZ6rs=;
	b=wvXJCm+IVPBSnLK5oECyn/RLmFRT/d85BDMzEW+yrPYLlV5ykM2yMaXKbwTCzlHkvtS0
	 cZrQFa9h9cVQKXOVvp+eOdYwATMds3m4+SjtyA3TVGg/hFxbUAim1MUWaWo5IhcXhd/IO
	 1gFy30/6q4bAg2VEL3N817AkM9WJfFGpYz8QUYboueCx0M4itHgBHwtAzziVccqzr0vRi
	 Hr9SdPqCjaQHacNAKQnzR8QKGhKB7uYUWHyalVEg7Odig8VhPibJZqf9CsCq0ubaqC9bB
	 68qkmfPOlxbgkq+XNK0CZFUInhUNtcspgbJOQV1grdaRR78hnuszYxYr8QxI/PK2FOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SQ+uurXh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cdVzgmKB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A5D606A338
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A5D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SQ+uurXh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cdVzgmKB
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VAPv1519498
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:47:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O6ZeE/FFLviBpLeODb4gNWwDfePJDM7w68S88RnZ6rs=; b=SQ+uurXhDGsIIzbx
	hnqb3cen5Y1MrNmXOMFhfrUb8jsB4OtznKiZEH7NMyAvp8U6FyxhJBl1Kn3XWMV9
	E8XZqHrb9TSE93ImOV0B2nSWwoZ1EpKbMgcS7srylZaIU01yi8itpj9wOvpi7Xz5
	nn67rB2vvSrPBWYMH9pCUJgHSFYUe0POF9WIwk6/oOlNCtr9DnbBqr872uwRK32r
	7OlIar4eVMyM0FBeiP2Q5T9FTqeJxCpt5Y73ZYqIyrfiBx7rVJO4GgytNb5CU+34
	YJMhROMCHtLs0sChaXWT1bJYnSGmSgndzd68Gr73QKmqedGUireaEkjL1Fb/nDlX
	jQL7RQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvashnh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:47:53 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce139d76d1eso319386a12.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 22:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922072; x=1798526872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O6ZeE/FFLviBpLeODb4gNWwDfePJDM7w68S88RnZ6rs=;
        b=cdVzgmKBJoelfKjFzAoeW9/XdRsl6bk9XUIaA1cUPngbBe7i8ShiC6T7daptaQNu3Q
         k9HUuPfrR15SQqLMtwgOHeMY6Cuc3r8ta6ONfb+vFxibcVNx5pR91BT4pRsrdLRnQynV
         tbjmT19gPE18bZFRYjel4YC2Sh5JaCWz/MgFGa8AZfeAQ0ItbZewEahr/xgqg/bdGvRj
         lYpmBByq5uCtFdPkLPdjysRER79JKpqDarkh1PuNLrNxB5/bz0NYd2XEJSNoPDu2ELdj
         bgqIlW5F2aWaWT01xA7V22pnDvUdP0jLW6Kc0ikpu0rHnT+mWlnmtaJtp5lBSm2AaqrP
         QoCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922072; x=1798526872;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O6ZeE/FFLviBpLeODb4gNWwDfePJDM7w68S88RnZ6rs=;
        b=wKAKXajQnT1Yd47tFXM2p4szV9WfxXeL/lzstVT1RZ/5n1jyeF+sApnEuohSvAwiRX
         40mPqv8hUqjlTZc84bi2EtxZNuEo4cHOEe2i4lAbowH9anAWGNaG0EI7oBgI8Y0NILKF
         0H628DTFGyG5wqogTkWX1UTCwYKsBxr5dcLc7Os9Zif4bv6i0JeY0/oKjD3/DfF06Yno
         iSO46bAPudOyD2wXZBbqSNGkmH92E5ZR6Q/2SKyeZ40KGV4P7v/ObBVXQtPlaXkiJZJ4
         Bg/wC7PNantiQUs6qIJQX5jgeMmsKuudnhoMfNqG7j/acanDK+QOF4cnHZRVJVKKoijL
         XCDw==
X-Forwarded-Encrypted: i=1; AL+hErFRWHDTsun8/Uts/ntaWHJ6PO3BKDNO78xCg4sgwVjzJaHvluC966X/xNZ0fnYzTLsn/zIfxEQu2qk472bV@vger.kernel.org
X-Gm-Message-State: AB4q+uGq/3/NcduZ50vdejYuL7MyLEw+GaAQB9H+CqW/rKqPHdc7bJdv
	uh06k51G80+Fy5kfofkAj0M+/VbGsSNEK0aipiIlxvXPt6sHdvY3qQwnwEInWMyTS3zTHLXvujX
	oyZjuWgeINT5Pmf4WsLli+cf/wsdMsUKPknx0Avvl7HEXhlkGx3ZxUI4kgQpjkTAuX38K
X-Gm-Gg: AZFdTZcn95S++W5k0pz/EKype+4vuWn3/DZRF0nvurOKplz7cK3igqohyH+A5835AVr
	C57BoWJX5aC6KDm/OPOGcplVtP5MeFH9ltcFX4qUPgsxAUFxY6VJocgZkbtXZn0YNCSA24jZcAs
	brBeuzZCPdxlQxyrJu6ZQe4ItU7og/FIbbF+O7/f2goI1uiRkBhDvttVckvR0ahTnynTgL5PhG4
	6LBe5YH1+Ex+kGG/7+uOrSsnJh0SA8uG1qh2TSrk1035CJNS5EHsotS4rrPlfFWDtM3I0X1bxje
	MXgp7VgfanvdxgEeyrlDGpGQVXMF+PJCmWSJwR/12NCWA17XlZ+JnMWGlXN9PRiC/9zCyuAISpT
	xBtwiMFo98VXtexGTqXyrkGDYBgHQJ2BNftKO7mZZQB6mWVAS7eNwfyclqWTxRjl6INCr6lCPDm
	WBPWPAg2Ok2krYIA==
X-Received: by 2002:a05:6a00:98d:b0:8f2:5229:49d1 with SMTP id d2e1a72fcca58-8f274dad236mr1153761b3a.51.1797922072191;
        Mon, 21 Dec 2026 22:47:52 -0800 (PST)
X-Received: by 2002:a05:6a00:98d:b0:8f2:5229:49d1 with SMTP id d2e1a72fcca58-8f274dad236mr1153743b3a.51.1797922071735;
        Mon, 21 Dec 2026 22:47:51 -0800 (PST)
Received: from [192.168.0.6] ([183.82.184.176])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b372sm7394441b3a.13.2026.12.21.22.47.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 22:47:51 -0800 (PST)
Message-ID: <1c85f83d-15bf-42b6-b9bd-ad5a457d62aa@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:17:45 +0530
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
Subject: Re: [PATCH 2/4] media: iris: Fix NULL dereference and leaks in the
 iris_open error handling
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
 <b0b65929-7c1e-44c6-ad13-80ac64719c55@linaro.org>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <b0b65929-7c1e-44c6-ad13-80ac64719c55@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a1d19 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=XMoqhDnEokvW6Sy6JsM86g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=JXA8iiLMIP6R-1E2wPoA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfXz9EVKgxYMUUz
 t1otyD57WiW5CvdVs3A27eTlpVNsxyadByRYPZvLhVjklrcH0/R0R3X5qVvRl+fyAsxnC2NTxhU
 bgPlrXpqxcOHMvg9An7Ug039ud7/O3oNwx6GrYF3IKnCdJKuyW9qUmVP7+etmYs2foDAD/sw8th
 XD7kxcOmUfMwnuOL5M8KE0vOJV/l2bb5UY+yszRSuG88ZW+DvtBMQbsFPdK5U1bOEPYk+q7+007
 3Nv2jzFLx5mYhIjnYkHeIXvmYJnM+zUT0O+chdKcA+uDJ37+DoKHW62b5dYh6qDDNvnK3ON+Q9A
 FxVfntO/5k0f6tWDcmPlNzJid4xBOBQuHyutBak5prOAWBl4zBXpzYCd+3KwFLWA+rdB0kBcKwB
 kFxl99G2hedgdU73IZ6/U1sh9mPDzUav7Zn+Y7/dNTrOz1sCdl4u3h797a40JdJywqs25LFxgGG
 z/Wxli5y62fSQ/6qW/Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX2E54slDuLKjb
 eFfXcBwpHCNbNUPb4Ug7+3NwdVXWoNLrgNXtau5mHSoY3IyZF9B9DprRl3ZhVM5BQnldFPeys5T
 aQuJO1TcpVPIhHH1om4ERzhEQyGeDXE=
X-Proofpoint-GUID: RP1yWTuTEe6KjRu6iEiQfO0k4pBDw1OZ
X-Proofpoint-ORIG-GUID: RP1yWTuTEe6KjRu6iEiQfO0k4pBDw1OZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

On 12/11/2026 6:00 AM, Bryan O'Donoghue wrote:
> On 03/12/2026 10:22, Gourav Kumar wrote:
>> The decoder instance init uses the format structures right after
>> allocating them, without checking for NULL, so a failed allocation
>> crashes when a decoder node is opened. The open error paths also leak
>> memory. If the instance init fails after the formats were allocated,
>> they are not freed. If adding the session fails, the control handler is
>> not freed.
> 
> Break up your NULL pointer checks and your error path fixes. Also nice
> catch on the free() of NULL can't believe that code slipped in.

Sure, will split in v2.

> 
> ---
> bod

