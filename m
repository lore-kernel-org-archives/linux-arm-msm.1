Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880648;
	b=4zqce3xbdysOkPnIG8+rn85nF3kWxUx7XPJUcPF9XPt66/HXKws3Ur/yisrIMYwdkJw/
	 6XavnOeD2PaN4BerGmkpJvcjJ0FMG43I4rTsq2zW/MZP90FnIat/binlPn5uL0+IvXKo7
	 y0f0AKWcwNyAc+e6oE34dD7haAq/Q2CdE6lCg6JDTjSWPkU3OhvbLtFVxOs0xuZT+PYY9
	 YzbRiAtq82dXA6xWpymvDQtNY4yYtaL9dpkSH6VzVFG50q4o9wM7ESWB0RK5lKq0UEMff
	 RKGB8T+ILg4OfIi8bb6hWgl2WCSQjs5jwTf+ECqBoQ59AWP50j3wLX0Lo8kb3Tzu1cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880648;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Zn9OaRMoD/zwGh7CEjSJCwPh9l/mtS+iOLdJeKCR1wg=;
	b=eWhXcY3NvmAVXLQy5UrDP1oBHvxitmuVoCRY4pWOA3Gr+UPc0FCpvPGaWe6Bz9U5MLAg
	 I1jTvmG1Po2RlxgWsYzsehAcYEX/IXFq46/jj4sHnJKCH2HsxoIZ400OTxRFKJJXGqe+E
	 tfkTOXvOoQxKOBs4E52hTi1TlTFPuR9Yr9ll2/2EuF+z7l8C8yhQpaB249GeMH0aAptSA
	 Tj/KqKHNfYfHV0b4gtgiHQtuCSAmb1yEiND4sm787g141HIDcPGD77fJIcDpq1mOKH8Hv
	 Aw1trxK6k2pP+dxHUSYuCGDjwpYnVRPA4mkO0lb3YKBHxgqSslbNLNMWi2xxDHu+7bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RYaTJhrc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OQf73OkW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3903606A331
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3903606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RYaTJhrc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OQf73OkW
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA3HO2d008736
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:30:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Zn9OaRMoD/zwGh7CEjSJCwPh9l/mtS+iOLdJeKCR1wg=; b=RYaTJhrcX9fGq6Ra
	qWNAP4v/QgQJGZZAQ7oQIzL6V+zHOTna4//2u62vZIEzedlkGOouIHfd8zFUbSmZ
	pevO5gq3G9sy2N6TlGR1BRxRpkb1zzBIdsUTOhDzQkdtJc1WaAJKofIdYHHJxc8w
	qYwfvjRJspZ+UVeCtgh2GGGJdvw25scPdXzMawnfZbDY4sQkXrl6B/cUb05ZPIgZ
	Pb9WA3XoYAWeoovV5fkfqWt7HcD3SiFPsYkxj75G+snx2RCq8KeJf7gQesVeEUo+
	EstVM8RACf5zIQy2xt4LXl3C5tdoXEKksKZTGYGFUbn3gQndjl1z1jDClkKA1h8c
	CDb/Iw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg01yy6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:30:45 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f400b34631so4975395ad.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 21:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796880645; x=1797485445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zn9OaRMoD/zwGh7CEjSJCwPh9l/mtS+iOLdJeKCR1wg=;
        b=OQf73OkWv48OkV9AnGust3kRasGu0D/a7s8oU661dTRcOE1b5iGn3b5hs/2xGxfjFY
         ovsdwDaLkJXJJ6ynhGvjxM7VbSERneiyyrPEgPHHxFEAA1JThpDU7cN48PgheJVW/nKV
         aQ48SwOQglhspI1E/uGPm5Mam6j2xNGO3W7kbds5cep7266/jf0xsJOuEk5BWhEgE0JV
         ORbDKlwR/UzEAJdUwqPy78BRJUxskE3uqPMovlHOi2AJb0jFsPL7gQEj92XQIfE4Ohv0
         VjOhWR/WmFbir/mc+S7YlF/X+DihggqDeDrk6ZvcjfhRbOHDqW9PyYMLXS3vYrEgNaq6
         0H/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880645; x=1797485445;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zn9OaRMoD/zwGh7CEjSJCwPh9l/mtS+iOLdJeKCR1wg=;
        b=sDslFQBjLarjWcWn6iQ3Iw+xuYctJS3cMtSwCJr5232Sb+K85kOQQhCewhJAOGG73A
         fwuOL/nfLPZeGhxAMEuMNRbBXe+H2Xb7MFEH//V+gUOZY3Rvjg7RJS041RZlDcooVMYp
         YmrH7NfjjzqQP9Ry1CarZzFzeXJb4P6CJGwMl0vtBaBtTESwhEAzsPliE+4LXmBSs7JO
         LU6KlQKI8InNj+3HA/hPWDhCXfsJWTPcil7N2Y+ayGTSMAhP8C67/bOg6fNGYTIvD9uo
         o6eCjQx2kmuvH/Xia9KNuqWDLJeVJWGKbn+cLUEe8m3+GlDG1+MmEq/l63d1c/NGbW39
         Bp4w==
X-Forwarded-Encrypted: i=1; AL+hErFZnkYg91la/CGPj84n4qi0aNaDrWphe8ukN2PNzGwIVO3POdlVqAX2oTuvO7uVjjsdHbZkoxUsu2058NON@vger.kernel.org
X-Gm-Message-State: AB4q+uHtL7elyECZufPUQ1QNnh1GK6BoPmDmB7ApKZnXZc4YMj9AEt9f
	KKrnPRUP4yopu0vARcegwU0JgNOo3ioKvGjpzxIwxpdQMWdvF3h71nzFP4VjktD9zG23boTFqg/
	uR/FG+OSF8ud6/qqOWASpDGcOfAubpHaxNGxr7MPVZc6IIY7DxyO60wlEMdq4FFkGzWrq
X-Gm-Gg: AZFdTZdiE/5MBOIhPLU98gfl9GTABGg54Pxxovz66GCgoFia7xK0sizckJQ3k1K0NkG
	cIeyFB4XjkcG9kde/L2Anz550g0ZHJmhb3HURYnMsMLLYuvq4+CWRMWVsWExSqMpK6kVnjZB0Q7
	LgUgz7lE9gpPjzCuSBfOg5U5lNuP5XZM9U5j9PsecbVwsCMs+OyXyGspHFxhKbuOAhzYfGhWuiJ
	eHvuL9wd4Dcq5Xd5LRGGNklGcTrYj2iqpANm4wmJXCkNE0YtpGcOyqHtLlcSk8cYJaiPXmMNw1Q
	xNl5MFt8i/8sI5WBdYeBxvYEJVQiDx7QUw9MlyBId6r56AnZZwWtxwcjTVQ1F0Jr6439+3gMXdg
	SZaPszoWGHOWmNeQyu5PE72NZWksyWxfB43NLEShRW7YAk0rHpsMkiNZuwfp24XNzK9rpKIpIre
	uPjk4mjJEBDDMvzA==
X-Received: by 2002:a17:902:e542:b0:2ef:e32d:f476 with SMTP id d9443c01a7336-2f42c3f98e7mr54073905ad.10.1796880644902;
        Wed, 09 Dec 2026 21:30:44 -0800 (PST)
X-Received: by 2002:a17:902:e542:b0:2ef:e32d:f476 with SMTP id d9443c01a7336-2f42c3f98e7mr54073655ad.10.1796880644422;
        Wed, 09 Dec 2026 21:30:44 -0800 (PST)
Received: from [192.168.1.15] ([203.212.209.163])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4683eb31esm1092365ad.65.2026.12.09.21.30.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:30:44 -0800 (PST)
Message-ID: <c9cb6609-0064-4b6b-b559-838c7c8ea3c8@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 11:00:40 +0530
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
Subject: Re: [PATCH] remoteproc: qcom_q6v5_pas: Release DTB firmware after
 loading it
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-remoteproc@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261127064025.1948456-1-gopikrishna.garmidi@oss.qualcomm.com>
 <179630942234.3310566.12465022023187939621@mail.ustc.edu.cn>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <179630942234.3310566.12465022023187939621@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: pjlgvyPowPsNOlqMnwchiIr8ko3gj69X
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX4Ht0qWgWQTpX
 9mWCU4+yXMM4Z2YEg2IwlC2eCJAFYEzLrcNVEqgW8qiwPUkcLVXhJ8Va6lJK61hqzo4UO7ko4nd
 wbZAMGhI07zfRxwciPXIImFMg2Hvi8mSt2Dlpvu1N9YHMLf+najpJS6Ux/5O16ulCoXEZzKdkrw
 3QmheqDzSxOgPd/YRIGH0dRFSk2q+wkSpyvpCyuxz36O8coH7EKqaLm1cvB8Dspyl/GegZKwr5O
 FNi9Ahv8TsSecrgfuihaBhke+FzWlQVQeautYMiK1dR2WNJoBdYhP8JrjKlMmtHqsb1SCge5YQT
 MBiYbqjl+BgwI+38W9xtYeTdD/pb6IjYgpcZNWcQ9n2OxzEjvrjn/oh8RFrNYBsDLDfjm6L5Ubv
 cZ7a817AdkRPL+LaRkZKTtgzyCBxz0hcfNZA/be1SB2RihbF88U45+oNFrVmhV9l9mbPGXlcOpQ
 uQ/P42RJj31YSz2uTSw==
X-Proofpoint-ORIG-GUID: pjlgvyPowPsNOlqMnwchiIr8ko3gj69X
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX7ccpKOZOpHE2
 yzgAc3qcda/yjHaYQFRK0ih/KTk1hNVGfe9b+GYxiT+y+e2nIOhA1u5OILyNMWubPLiHtV2klGl
 5FA9qDhhAlEnZVpW11/WQH3P880TC44=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a3905 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=VoKiTeCIJavVAOBWSpAthg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=mylT7Q10B8vYTgYzvqIA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100021

On 12/3/2026 8:20 PM, Qianhui Xu wrote:
> Hi Gopikrishna,
> We sent the same change on 2026-10-27 as "remoteproc: qcom_q6v5_pas:
> release DTB firmware"
> (<20261027132944.242550-1-xiaqinghuan@mail.ustc.edu.cn>).
> Our version releases through a local variable and drops the
> pas->dtb_firmware member, so the pointer cannot be used after the image is
> in the carveout; yours keeps the member and sets it to NULL. Behaviour on
> this path is the same.
> 
> I would prefer to keep the earlier one, since it removes the member rather
> than leaving a NULL-valued one behind. If you think your form should win,
> please say so and I will withdraw ours.
> Regards, Qianhui
> ---
> Prepared with AI assistance (pi coding agent); reviewed and edited by me.

https://lore.kernel.org/lkml/20261022-b4-qcom_pas_dtb_fw_release-v1-1-d92d84a05544@oss.qualcomm.com/

Thanks,
Gopikrishna

