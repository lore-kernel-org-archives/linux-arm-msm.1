Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097550;
	b=4OarReNI9LlheQ3FQc2fzzfW7Dp/d8LTb1iIWj0rveFRbQ4VxWk06hOy5ITmbazHKohl
	 VOL3SoZY8XfxHA2CBV+GGSkv1h54imXpTPY376CqCiNPPo1Y7nMcYiUpoJzyBtdMRL92t
	 q6pL6C+uFypbMDOOZ7JVZ2gP09PSpPJF4F49CoTKpg5Z+yeed2XHTADnaBXdl/DrlbOhA
	 wiCfUlvFgPH+edhe66Hr65btHxwK0oNDg9hMaV8KeP2BA1T0+em/CzZic3sXszkN1WkrQ
	 iZJTWYwGsZ4zf6l3cpQZDyohnFgMibXt4cPMMWkwS6AGJOMSuEFLnvQUKUhyM6Cp/MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
	b=tS+ckRWOS1FGFwB7F282gkkvNQmJRZdoUflTmSCx5mxaaZmM7NVY1WuOWOijAvHTZ4cV
	 b9J5VMcB2I34lS7dnvySerNuVr/h6Hpp7tf8EgY3D+dItDmVHYOj2Ro/9h9YvQFZ8F5+E
	 vc77yRBsZuHV8NHyxpqm9RiE1pAs5ASLwkQyOAW+6Xz2b5XAu6S4FM2lBMA8cWHvgJL+N
	 R3J9vFAwQ9RbrMiaZKBmQGSp+p6VVfVHFj5/ELshSR8NC8LcDk6v/aP5+smCknCyRyjuN
	 A/J0JI5QcqSVHKAJBVtxqbXdvzgOXOR5Ejl6+iAoVXL02Gefq8Nf+4kXWGiFkG1Nv1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XL7Nzcrc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HFFnsDvG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DAC4606A31D
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 17:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DAC4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XL7Nzcrc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HFFnsDvG
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58T2N1069350
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 17:45:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:references
	:subject:to; s=qcppdkim1; bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH
	9UUH9+CU=; b=XL7NzcrcGCsNY40ntzKgA87WnC7ZVGP35sBUiLVAV9L0oqIASfG
	NUFiXkn38/B4C0m0YHXIaTk1Cox411FdaeFUJ8VEe8wmtKxNJduUQuvDzYXCrXFw
	oQlJtmnSS1FHQ2zUlaijxpxaRhpGKJVghCyDo99/nPWSB6/EZ3wq+OcAgPTrXGOV
	QS3L2z14wGmWguT3kIiRHTyZNlWII0Vb1/6pGyE+cpJvPCFgq61Lvqto4lA/aLH+
	5qb1zgxzoqNraHSlwxqEkaDnG/SHKRktZWaWxvud2iLREYq2xSXKw0Vc6UAJcsnV
	vV1qB8zj8PRe8zvLHMH/wmZgO0GRhBsQWrg==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjns6nk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 17:45:48 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4bfc0b441so28264107b3.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 09:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797097548; x=1797702348; darn=vger.kernel.org;
        h=content-type:message-id:date:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
        b=HFFnsDvGM6DlX/9xHUeBp6GBwKYw8CgHRGyFoy2IvwiKpSOlZGaIyBPo9Z+jgZ1ud/
         DGW4rJpV6P7eoHEN4ChJGO3x8EfIrJRMLhmVivO5vVAHKa+fZqlra+wf7UYRn1Dr++cA
         n2OhL0UPNqTWoft4lH63CJeTl2LBRvnrBvzfCa3ImCYOij5m3vFVtfovAJZAb61KMJtD
         5Ap1jEign/3Cd61ClTmx1g+3kjqYArgXPIMYqviRwxDDCS5EBgKHHC4d55rjT47fNeNA
         4DpZiKr3nG+U+CFh1GXOex7/1Qf94UY8hAxhD3osSg/75wv70t+F5TJSGTflseJ7jxNu
         rn8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097548; x=1797702348;
        h=content-type:message-id:date:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
        b=yPhcAxR61inPRDJSoif3t5iDisDPRD4n8TXIuGMlFcylsz5k8ZINfbrM2ZayHYL1Hy
         uPRQzqyL43WR/dhGhUncMiqf6oi10ujT5oUGPb3ab9a2ax6Zttq/NfhYAfITx2JThqkg
         cBnq0enXXNgSxI8l3gzy9HcQM5aEeNv+QRwCix+7uUknrkXjcmninNCPuP769AwiK3FY
         7ByaGxy0uDYiUo6ub1pEG6r0SLMmASxR6UzSvgOTBx2ZFeGCIwK1o0vyCx2/zO5otnBU
         8lXg86pIJQm0MJXuAdFlHiCo/gyIPfbeUve3zEVkw0elG6MqVjfl0gAcaB9XJs8YnhdB
         1WmA==
X-Forwarded-Encrypted: i=1; AL+hErGEI+dzq0H+IlllhkeM3VBaEWGsiAs8fJB06SKBnPaG5k+jA46FIYpCGfH5zpUJhL3opQVaT6usDYjt0Nwp@vger.kernel.org
X-Gm-Message-State: AB4q+uGOLQLeZXatgISJAlcIK4HSldWAGdU6NJE4SfyfA5aAc9ghNeeu
	WqN1R1cxCvw6/akoZ+WEOq/xd3bLC/n7lj0VbzS/iAa10tQevTHL8RiDmm32G8KUicno2C2fwAO
	QHFpk/yM4de/q+19GYYR5PGOmYoU1eCWtm8L/FfCAXxFPulsQ9pJiVnlXKUxa0Ljaniyr
X-Gm-Gg: AZFdTZeQqsgEJ0BS4PBs/ELrAW2puIiVzRAEYAs+uIDa5IpKBbJjLqhpA5EpoEAlkCm
	kAjgtTwj6Vcqw02EBFexdXQlXYV6wdEl5TBmpinSaeFrmvRKbPXnYT37hRYHE+RVSStyF32d9bM
	MrxPr8DyXUhcf10Pd3isfMQNjoebWxVfLWBxGkzDTddyYbvLms3HK+itniyndjgrNn+z7t84oAj
	fOQ0zsnhIKQWCAB6iX5AWlLHuciuPqPDF6gP9W639EL6i4XmgmqZJYG3ZO3PNI2dl11vknxWL3E
	lsFny/o1PhGygIhRGZq/5u5P/8qGoaTZfzknOLa3ycGx5cDv2MIys2aN8vGkAw/LsVaLfSmi+Sf
	hoF9bfSjFifERaWbQmbVfbhSOhDmxIYmrkgS4eq+7ThPxGPyHC2UG0uCs3hNQyyWY+lYBIRKWAo
	cI7qnomORun2/475US0wctHnPKXph0UDIOZGxKwnCx2l8c
X-Received: by 2002:a05:690c:f15:b0:8b4:cba5:fd6c with SMTP id 00721157ae682-8b77746b8bdmr4994537b3.22.1797097547671;
        Sat, 12 Dec 2026 09:45:47 -0800 (PST)
X-Received: by 2002:a05:690c:f15:b0:8b4:cba5:fd6c with SMTP id 00721157ae682-8b77746b8bdmr4994447b3.22.1797097547084;
        Sat, 12 Dec 2026 09:45:47 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b7fac42sm3616127b3.7.2026.12.12.09.45.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:45:46 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 4/8] arm64: dts: qcom: hawi: add LPASS audio subsystem nodes
In-Reply-To: <20260923084627.748920-5-prasad.kumpatla@oss.qualcomm.com>
References: <20260923084627.748920-1-prasad.kumpatla@oss.qualcomm.com> <20260923084627.748920-5-prasad.kumpatla@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 17:45:45 -0000
Message-ID: <179709754593.1586321.7819471941943711324@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA3MCBTYWx0ZWRfXwGT8rb8/RAOV
 zgUk40y3CzpO1Q1vghwAO5UMDFhngu+p+gG20bsR8f9ISRKIPU90XLXGMmhVQZx1KpRfA/XRM6n
 BzsSxmepgC/SbweMeox+RnU87AgAtnn0zUkQVtRyLUjm7cXaUiEkGUotMrcz/PqI/YffHNqw5Oi
 iyEg7Cv5LY/byTJCdIIgi7OZONkTDtUYo51ceCbMo1fFguN3RMQo1pX3yACUoNsAwU3lTEJ+KdK
 3WvsgCYxGNc3kTn28g74Q22DLIRIUWpuqjmql5LCX7qPP+da+DbOTYuJUmmHsKsLmvPL4ZXi7H3
 tlIHNBvRhDhjR0YBFqbDZ6n/hEs0UdcjeDHTZKFC6mQ0I85OqLzinVDDtxTDM/P/ndDmJUaghxs
 BIitOGRJz/bLMzUcz4tx2ew8wAV4VFyxGngIVYp9JtXCvG5UAaE6jZtt9eLHXmjTMwxrDqX0QlW
 Q+fYIOsp87mKjKl23wg==
X-Proofpoint-GUID: qDgi2Q760fFDeDiB3GA763dP0DWRF0e5
X-Proofpoint-ORIG-GUID: qDgi2Q760fFDeDiB3GA763dP0DWRF0e5
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1d884c cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=sOnDfXEmMANyBQqeG2kA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA3MCBTYWx0ZWRfX3+mMWx/ZMelF
 mwxbnsImG3Sue51hSfjM82shORFv6WTHfoOSprbv0nOAew+pUxWp67IsqDQLXdbUkB0kKg8DtZR
 xRmPZtPWMfxVTlMpQTEVdlEj3ysEv00=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120070
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
