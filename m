Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899580;
	b=uLWl8YmTWViLYee6FVWkF5++1Y38zlZCLknkBSjvO+6+VU3z47AOHCvblKPH8Xnu2I7J
	 /U1gHPJToAPVpC5w80VEfcZJw0BFWJzm9PbHDNow92gmwASfgqa3aNxcwv2xK4b+iWzAG
	 Vd8P+0qiTa1Febm8YuQ5/vr9oL13JZ5p5x0s0wT646dDOF0UFJT0NjvkKm1GK8KZjREIr
	 zv02OowKA/t3rM4pS0oInNYGiYQzQaOhJngSF0ZKVQLHN8b9gefIyQ2o4ZFufYUUSkrMb
	 Fcd4fjl556IFrUHwvU6uVpIgJIMOWw6ZBMpjG/w2tZL1GxhkKDs9ZeF8kwNei1Hkp9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899580;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9GQ7hyQN3pnwIYYjKfDXg7VZQHddiTcrfYRovvLmKHQ=;
	b=bhiP2Lat4Hqi8zmCtl0RYFa5hi6j4uyKBlqsJzNT5x9FrqHUsCA+ep7rZLzhwgFa36+L
	 mFmgRgsh6qZBm0M6AhGQGCDAxCvvYMgPLZ+/kwJdJAZZpWmyAC4XEJrUfZlfIr607dCxR
	 zy6N6aLFPPgax+x4cy2QkwO9doxnwb9U+Vsiezk6pcLpNKq0sfmQ3vM2RJ8i6QBsaW+tA
	 pN3/VXpk5OG8I1i0gshiODv6CYgBRYaZ6dLNncYLP/FfnYqxAH/H78EGKAOQm+/3qP2xG
	 l/FYXyHEAvRxpeAiPRjC9fXSVBvjHflYj0FTzSng5N+gPiE6/qTbyhMEjVVl0edkcFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ftL9rPR1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="iTnz8/Dx";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EEA6606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 14:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EEA6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ftL9rPR1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iTnz8/Dx
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 702Bckvh2875941
	for <linux-arm-msm@vger.kernel.org>; Sat, 2 Jan 2027 14:19:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=9GQ7hyQN3pnwIYYjKfDXg7VZQHddiTcrfYRovvLmKHQ=; b=ft
	L9rPR16JcdLLxZmECpeLCI6hKrYgwfiblWS1jNC26Ifi6Ulz7Oab9XbNdccgadWe
	yHQBMmCHQraCzgCW7C6l5VGHSQqPjMh+QbyV152g9RGz1cUr/9MZMQbdLb2Hn8MN
	QEBQOt/Xg+4S2WnVrvsLrmJnT93cQ1pp+411mm74Tcc9Vlwi8G8eTkVGZ+eo7NLS
	RwZPD6SFAMDaGDucM5f3zo2DKtZixb3M8BJSOQf8AP9m5Xv/ESOLbOI8FiyIowMi
	poScZZlmkd2R8AXgyhbj7iAeyPHihJsrvcxs/l6kjgWQssgnU3EpIta5FApJSMHt
	MsyQdowdNMEvmZ6+JgPw==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxrjj8wn0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 02 Jan 2027 14:19:33 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b7ebe3b548so101181557b3.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 02 Jan 2027 06:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798899573; x=1799504373; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9GQ7hyQN3pnwIYYjKfDXg7VZQHddiTcrfYRovvLmKHQ=;
        b=iTnz8/DxSfuwuSddN5Dmzu8A/bspJI1ZrNNDJdZoomoY3XJqpufDMMax71W8rdVmIF
         Dzg+wOZTPT8GGyVHHmzwxM7lAog4lUqd5asktQeFwBReOFD8XQZVjsSEa+l/h09IDswX
         LaMwog9hNjjPyNm/5/36cTbjemRoypewKh+EzJO7tRsqvZEr/i1Igonqr91vlG16XHC/
         H22xTqomwYWzOm4g8VyEqeHzMpYz42Qdr+r7gFWXQ+52pIGxtLIqUbPlcDVRasX5s9c+
         vjPp2SZU7a8ZzdH+DHLi6v5wqXAJS2OKjzbJE4BjdOhj8WEr7+sQpNH1svyjR4tbKKrm
         9cVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899573; x=1799504373;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9GQ7hyQN3pnwIYYjKfDXg7VZQHddiTcrfYRovvLmKHQ=;
        b=gVDgYIGT6iXGY35U1TaEOg6GwjAoKGanfZZRUrT0vQr0LVS0X1JZlHDfibm9kisVIS
         rt7qjJJH0rLR0JpvlccwFYtVHJ1+5sqT3eppah9baxXUOa4YcShp+XzQrm3aPRTAksoH
         AgywSF/gboF9uXnC89kCUt0pHfwVJLg+0Z0BZK2OpdasbAw3W+EZVA594Q5yShj01s4T
         1jPDBleF6d7zLNFcMNRiwWWfDAoFv8KWKL/yILwc+B12H2OxEbq4Dx9SXC9hHwq9LynM
         aZZGfZkivq/+Bhy1MX3ViiO4QjKztDSxrBfw0NBlYTZmbdQP/2iaLkI6C7qWO8mcxO5x
         R3lQ==
X-Forwarded-Encrypted: i=1; AL+hErEWoekIfL4Kh+80zVMZklOnFUyAwQjFvPjxUwt0Lg3DuRiV01bn7OpDJtHbE3mmdOjE92rWhGix+H1crnD1@vger.kernel.org
X-Gm-Message-State: AB4q+uGBPVYEPF6CyOh7FAXegk+hVTL4q4tE36BksLBuCUatCQ4wBdLR
	c5103LOaOUZ2Df840qoPM2+qvfygdzihLEIJh34RGFAWcjPPbGLUZ+785PShGPpcuL8/FbZUMae
	AzFLw5AuctbmJQm9xh+DBK75wUcgsjYmQbQOnO0U6VHV66Jxp6FRvY3EkpDsx5kbOWUVM
X-Gm-Gg: AZFdTZfShib2SPM8jF0z75/abcV4lhpn3Q9O38Ndu3azgO21BJjlAx7q4VN4+5tjtq9
	lYP8IxieGhEAEsS7rlS2rep6rs2pzr0go1X+jADeXeVg9hD8LkZj5QgH3+n3nSM0ffEKeyohEem
	pM1YMbKK6VlhJFQ9EgWJf8LRfWJHni9LYScM8MpJSUGJs0jwEBLRiaPiTksnpk4qQ2bggqj2sMN
	F4OLNAEkB/Ntd0OfB9gBuJHS+VfnXfvpRrhqVn3NZVRSqBLbdTU43J7QOkrI58FNFblCX7H0YmF
	2yXk50oDdd0HbvsKv8aZ8C9Y3MCSbJujvvNAU6/WIJlegql/2Z/DRrbUZcSfpzzxrS+ol5dsGp2
	dj3rfHxSr0aekxOAGY52UUTmQdpZtcOQbIJXPZcu3+ZN9a23gFqlONLUFLU5uR2ZmqvPIHq9Avs
	PlkBZz5uyPJeaLtLTWLWhiGWk16WcmfdLMqjWxsoagR/0cETCK4lay/05qqA==
X-Received: by 2002:a05:690c:e64c:20b0:8b4:deb1:4b06 with SMTP id 00721157ae682-8b91913c242mr61539987b3.6.1798899572782;
        Sat, 02 Jan 2027 06:19:32 -0800 (PST)
X-Received: by 2002:a05:690c:e64c:20b0:8b4:deb1:4b06 with SMTP id 00721157ae682-8b91913c242mr61539887b3.6.1798899572166;
        Sat, 02 Jan 2027 06:19:32 -0800 (PST)
Received: from [100.117.202.52] (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ecff74sm188521497b3.25.2027.01.02.06.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:19:31 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Nitin Rawat <nitin.rawat@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bart Van Assche <bvanassche@acm.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "Martin K. Petersen" <martin.petersen@oracle.com>,
        linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH V1 0/2] scsi: ufs: ufs-qcom: Fix OCP issue during powerdown
In-Reply-To: <20260531235011.1052706-1-nitin.rawat@oss.qualcomm.com>
References: <20260531235011.1052706-1-nitin.rawat@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 09:19:25 -0500
Message-ID: <179889956532.123160.2820444978738548847@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: lquZ3JBUNqrG4QQdD30sSqey_n-WHvCY
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDA1NiBTYWx0ZWRfX1ddlZzXg4eSK
 cYoQ3s7LJgxwDNUbwT4COF/edWODVV46tvVs/P8ZJ7769v8tjvS4FC5zVn0rmLIZyZ19y+jszBl
 q2u7f2zObGdu3E4OEaOK3Griux3bU0c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDA1NiBTYWx0ZWRfXz88ouXwD4MKa
 VST2RqM86F5v44wKbfIkcYABmlwQyoUINxWm5l1mtFDYKjt1vDozpi5Af6WyQYDqG0QcAgLoCpv
 eSDYQZU0lSURYv7rFRT3YZBAytvDW8PmFxatf/0F9zzoBIvtNDAagBoWBiHfUy0sDue/d2GQv6a
 cjjxj1WWN7wlGMw7XMZMeoNo7PSvSxD9YuKWnlw+R1VgqJnmvSix93WChp420/JdHwMIchsrHpy
 YwL5IkJaII7vi8Fo7Qdt3cOw7geFdUJg9FiC53Odp4uVC5fzUVxM/sL2UIKoDVijAQXuBovVvD+
 6TeJEpsUmblbzcbAqZT5bFf+h+jG5G3E5N7vnamqOMIsfpFk2s/RapfQpJUP5KFl2oz6gHnf8pp
 YILv914Irsj1YbYxiAfY1bZN578qF17BZUzA8fjAe+MtDSHkV/Fax8qekYTiLGiwGliR325yDvP
 2MGLUExE0sBvKDv8vOw==
X-Authority-Analysis: v=2.4 cv=QbzzLcbv c=1 sm=1 tr=0 ts=6b390775 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=6jbKIeu7AAAA:8 a=EUspDBNiAAAA:8 a=7QyMp65xPiEFDMZDzagA:9
 a=kA6IBgd4cpdPkAWqgNAz:22 a=-0VUF4iAjVmhXKmeMUOz:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: lquZ3JBUNqrG4QQdD30sSqey_n-WHvCY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 clxscore=1015 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701020056
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

On Mon, Jun 01, 2026 at 05:20:09AM +0530, Nitin Rawat wrote:

[...]

> The 10ms delay fix is insufficient for Micron UFS parts.

Without these two patches the Lemans EVK, which has a Micron part, hangs
on reboot and power-off [1], with them it reboots [2] and powers off [3]
every time.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>

[1] https://lava.infra.foundries.io/scheduler/job/742745#L1662
[2] https://lava.infra.foundries.io/scheduler/job/742745#L6458
[3] https://lava.infra.foundries.io/scheduler/job/742745#L15381
