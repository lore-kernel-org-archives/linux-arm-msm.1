Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515271;
	b=eSGifkOY6cIv56S6O8um1nuZwYj9wGpnUV0hnTZGHWMedQiJiFftQo0+I76XLhBTO4EN
	 hd0VkVCpDMWeHnl1BWr9nssCwk6pU/b59MBma8UyHr4yK2EfE7Wvy6h+VXm3Ioxdla/IP
	 NhBEMD0li0bGM7M69heF9J+x3YwepbrVRRlx55nXe+n4zx2ZfatNcoKp+st5wMLFC/IB5
	 pC3G+WoFaCFkJ8JRXjDQ8bcGdJBjTRB10Q2nbMjJHnKaazWzRXeD5HyQ/5Mt6kNHypmmy
	 +qiVaEQXnlITClaSKnvvL+GXNoilwj2BTlLgcVl+b1abqoxZVIWuR/0VbO/gcaMeyHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515271;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=38GYWbRUmxnwuAq1s6kUbtm3VEjnOknysimWuyH2Q+E=;
	b=RdP9/fbKUT7KLrceqjTCWHSh+o3Z7Gc1ct0c/pdmvOsNqmS7kuYBEW1Y8cKb/vkK0p8r
	 3JVCq7YKkninBJnXXzkIQn5VjZ5J+t6ZNON+FvB+AbWIsg7Umrww7IUIlS83Xd0b7U/YU
	 Qb/ROCr7V9Dty3GwaL1NHdFMS8iimVko7fFv8h/O4GV0eAgb1o6UWDAUgMIerzeyWj8fe
	 zZtkQ6nozSKKXx3CeBbkbnAUJhlo/2xjotCvNvTibq1CLGLZpQsCOc63FQmXkboPfITXX
	 sNv4Ny5nE6NnxKM1nWMQZIP9HaO2iSL8iQk/5F49ckHbuBNnidRUCU49GOy0zAEtBlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R0vJRbCa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=asc347lv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85425606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85425606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R0vJRbCa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=asc347lv
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQdbN3463520
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:47:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=38GYWbRUmxnwuAq1s6kUbtm3
	VEjnOknysimWuyH2Q+E=; b=R0vJRbCaPPPT0YQizLzRxJlwLUfdmvJrk8/PSzn3
	j3L8pOgt4zH8NQdQAFEv822GpTEaMeSGHq1l6nMfDlfdyO6j4akk95FIqY3sgeOZ
	E7jgiW7g/HdG5timHXJY6pcL92ntu89QLqa91b6VX0hW+HzA1qLnMqjaDG6bntU/
	0cFgoDfFF8ImOhJOeg1eV9LpvhFuX9leMbfOzmA0vgerV0LMFluaQAmCqIA3MXhG
	tBAo97zUbHGIqknta1/oTyC13GS2tJulQztc+2xOGCmnn+nWMx8icxo/EV7czcEN
	8kDO/c8PvNBdJ7HF/cyXtv9OCSKxV2RGcUMFi+WTFOOG/w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgjb5t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:47:49 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844cb60so128473585a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:47:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515269; x=1798120069; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=38GYWbRUmxnwuAq1s6kUbtm3VEjnOknysimWuyH2Q+E=;
        b=asc347lvzQk5NBxJmAdlc3E+dQ2+92V6+0J2fo/6rYQU10af9Zn/8cXhGP5agFJGCK
         TdF+lcWUf5m2RE0Ydd9uIhJrpYB4y7OVmhDoJlytsptEFI5nOHedjjUo4Akyj7rRn2TI
         mGKLmf8btmBz1qCo/62uexmI+qYRD+494zN84h2Su0BO7bLdwqxD2lixcwTkRLtySnXS
         vIVJOjNt8fI1VPB4T4bCAhr2Me3u0uftgqWXBxWkf80IHMQd1JEyh+gBBJytfeh5f1m4
         XsJu83G1TQMO22LZPACva34cNt0Q6KgEILkdKmrOa/0lwZ1XZqaEFtd3fOYeDiN1r1gk
         /NPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515269; x=1798120069;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=38GYWbRUmxnwuAq1s6kUbtm3VEjnOknysimWuyH2Q+E=;
        b=e7V6OKVX0OHqLkAE4Jsp0bAtrW8AiRRdeqqWn7Luy/6OrcLkPTcCsu8wD0REzJnqd1
         v/+fzhAUlswV8XEyUCFatH+/N2IhrTXfunLtUeLUBSL+kr+L41jeVwt4PpcHFO1rgSO0
         KHosNHxTPN2B2VdkP2Zjufy7p8tIi8c23AwsN6QYAYdPgP1heArk0VyMvt1E5AHeMbdj
         ValJ3ZysdbIGIIBi+4gEcdFpfnJ5IznO6odHh9QH9FRYNbg1NJMAzKTYWUuPNUxrL8de
         OfSPUNk55H6mCtyT8Hcblk92wfF5pAV9dX7c0eJiWTf8msUVfd98+sAEv0TgFhtVqjOW
         44/g==
X-Forwarded-Encrypted: i=1; AL+hErHJhhDosGVfFx6HEjx7vznypI2vbol+S4ryvGD5Q4j2CNFhprL4WdJokRuNtOuEVgsB87JFntkQieJ7EnUM@vger.kernel.org
X-Gm-Message-State: AB4q+uHUBNmhohJVxb7GCGspcaY487TCwXwOMI9FAn2urc1xF2IrBPEv
	+50SXodFRmTRDroDbhWohya636woNt+oTnBimhwP3EUIBRZPZEuQaMdNJnTryE90QH4/mwo7PFL
	v8T+kUVgFLc5FIonDacQxrJ+ulTKVh421S9hxeEgQMXmeE6508Ulxf2Etfs5zUZurFPCA
X-Gm-Gg: AZFdTZcOwbhH39Pww5u3We6SjtzxvdIOWHVLwCWhVeFxroL710Qp2r7WR6dhjlgzOc1
	5l23dcbDG92LCNkl22F7qdDQ5pvnoyrDHijQcQUDYDRMul3qL0aowsBm6Dk1H6h2/5nBUUonn3J
	djowWiayuSxKapaTgn7IPo9auHH7SWhEZphgdzlHyx4+5hnsPL0iXhjlXiHPS1TcYFyx2yqa76C
	I5bmBS6JJjd4mj/LiLINvk+XG+dhgDTSV7WrvMmtyz4fLCjP6EnvpU1Ifbk+sF2ztpVp7rlaCn0
	JXr221u03ll923TRVcDHaS+Fz5tvyWdHba4L/0r2+c6ULUkzK+K8bOpI1cCx8eAhQCLiqygDrdI
	cbW2LwSIIIMz9W7hvt+QwLUVEfhTnIC1hE+/FvxFN9Ba3eDHFLG795zq5i0HhmTzssLo0PIp4dv
	4o
X-Received: by 2002:a05:620a:179f:b0:949:b99e:1d6f with SMTP id af79cd13be357-94e664122abmr634926085a.0.1797515268434;
        Thu, 17 Dec 2026 05:47:48 -0800 (PST)
X-Received: by 2002:a05:620a:179f:b0:949:b99e:1d6f with SMTP id af79cd13be357-94e664122abmr634920285a.0.1797515267844;
        Thu, 17 Dec 2026 05:47:47 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm220304595e9.3.2026.12.17.05.47.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:47:47 -0800 (PST)
Date: Thu, 17 Dec 2026 15:47:45 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
Subject: Re: [PATCH 5/7] clk: qcom: mmcc-msm8996: enable runtime PM
Message-ID: <fqp4vyb3yl5hzsho7hxjailoa4nywr6eefozcba2n7ec2tes4p@7adhw6te7j5r>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
X-Proofpoint-GUID: QbEdGa-TqBh88nr1XJjtcZhTnaXt4UeG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX3X8EyHJAWZfC
 mchlEJXZ64JdJ0Uh0r1ncFrWNskme7qUNpEH4lQSwWC6UCKf4L/eEh+f30q5eeyyQv2EmGmUVK2
 DacjeD9MnKPCvdiaT0TM4r4UWTrvHNQJ2+rRy4M6jkWqGoqLuseRDhEBLiIldW6+d0oVq+rYJnL
 PTwGelGoKFsoh6uQapXMh/lUlsYU57b1/OPETjf+3Dyi4zaeQXgP6XD9iVfkgkcjtsHQfOth4kA
 BCORSCeKDxO+lBC2r4DOnzrWa6/iFeggzOwXOM/tllIk+lHV/I+kOm1KuWuPC/eOZ+oW9IfkBX2
 EbJ2GO4wHoq/R5sD7W9E7lb7xygY1MupM59oV3gkhbHL2sOY9CGcazSxBalESLIc88KhMca69gP
 Bb48zQv4iZnP93guK4ZU8w6TEzSV1xHaS2I3SZSADICYJpKM1xAH4a6dYOkgUF/gB7ufg67EzS+
 lVdDGUzDDl251W2v+Iw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXzNcTJecKZISl
 ThrBjgn5qrcjfxB3/iRqb1fVUf4hixA1WVpTRDI3RFJqc4Wx6LQHg/l0/NtL3NlHpBXwNfBytPB
 MuJvlPW8t7GsfZ3gUg6HAGICf6/UPxU=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23e805 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Y0N--b1nxQ2MQVehcAEA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: QbEdGa-TqBh88nr1XJjtcZhTnaXt4UeG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 26-12-17 15:35:26, Dmitry Baryshkov wrote:
> A performance state the video codec asks for travels up from VENUS_GDSC
> through MMAGIC_VIDEO_GDSC to the power domain of the MMSS clock
> controller, but the controller does not use runtime PM, so it never
> holds that domain itself and the vote does not reach the CX rail.
> 
> Enable runtime PM for it, like the newer Qualcomm clock controllers.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
