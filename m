Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903402;
	b=h42frDzuPK3r7K5yiqQ/QZuiZMgLnGr8qS+jkpAGO8PbQMtsT1P6GabwQOj1HCgPncj5
	 aUufbwUhNaferQ2YC2/hNo8fEDsHH2XAavDuXQUb49mKgCc9zq1J5+yR3LzQMv6WfU2EA
	 lpjPIxPC7ovQurVaiUD9Y4KU272DbR/C29ynSomf7sqqKUG1pjcSKXuaixtzUyUf4QT94
	 SsJ4lU80tJxEClrsyuOI+NMQr5WlD6UV5ILKve0rxvM3Vt8XKFqR3MOW58xk3zfFjfUHS
	 94itupGZPt40yJ5q/DRis1GlF355dNh2y2k0k5nac3raLb0wWaVVa62AjEN6Vflt8yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903402;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eRMrbNIUlO6Qcc0vwLY+uPVyhQqupia938I49NMrT9U=;
	b=IGv2cC8rcMx8HIengo1kOTQ6qvWcMeiiHEvqHWgiLqYXru+PdcxhHPLSqXwcbl02SnNl
	 TsiOGuwX0P7MGRaYXKt36SiBSbtCrOlnMx+XnlrEDn4BZK7I+yQz4pPbb0LZZBx2OyIam
	 YQYYcb5r0PSo6YxQ19ZxXl+W9Rk1qT2vUMZf+FgFb0xFLz92yUKpDeG8GYb/27kxURuPj
	 +AFyvkE3KK7N51X2SIxP7uTpkYWz1CQSNfk4qCcbur3Bu/0zSH/o4I+xw0q5Ph553dYDg
	 cN7VCw7YKsLGy+GWYLrtoxILxjuZHPU8dQYWLNKAtR9fMv2U9drfNotM3rvoRsmjoKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XDlOrX6G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GCJ6OhkB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38B6606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A38B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XDlOrX6G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GCJ6OhkB
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA69CR14013303
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:50:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eRMrbNIUlO6Qcc0vwLY+uPVyhQqupia938I49NMrT9U=; b=XDlOrX6GOEZckscI
	8WpYGGhXGLZz5aK6LaEasqfydRtMaOjKonTZo0MytOAQ1xTe0m7tEW1qhZW2QSUy
	m1kSldUiDGlF88RQC9/xxQGR6zQ8ptk/gqfdThs/z2BGvCfWwi+WH1sen5+NbZSo
	pn7NBNfaAxaMGcZC3iN4Uzbw4zEJW+PVD4ckUf83rUtXwxPAFEGDSYCI+cmxq5Ne
	4yFnVpnE/ptHmSmT24LfjAX8oB9JsTtI8JnPwSuJOv3t7iwgPj/C9KUq7+hLhL2a
	hU0DC68mblmoAYVDRAjD2VQI7zkk9Mtnd/Q45irMJUHdq0WcPovNAVujNCXqkX+Z
	xrTR9Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje97uw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:50:00 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f3fd180b58so25985315ad.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:50:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796903400; x=1797508200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eRMrbNIUlO6Qcc0vwLY+uPVyhQqupia938I49NMrT9U=;
        b=GCJ6OhkBCwFLDd+rYCD8B+kiACTvllpFqcBHy1X8gze4oZU69GS1rzE8AmOL6qBGg7
         PYWhvJ4QxsL+/ueehEKThimg4Y5Xi+7fOeL1tgcB59xN9q8Zdlu93REmk/NSvdBHUPBJ
         j6xR4rJ2eTeI8ceFfYgW6GsLc9Tt3g5//+l+ZxvUXuTLtTLsE8DzK0iz/s4Hkpa/7iEN
         IDdrSWZcsnSwOoAyKmmzBIWWcbT3roNSFnkqZ/mTIUE+WKZmOC82TBqvqPuzIvbMYLI1
         bMpPsv86rpyoj8gmE3sScXsMjm2zUyPtnH/iFNmVJQkWAHYig5nDzl+XBANDQ05cCtjR
         fbfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903400; x=1797508200;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eRMrbNIUlO6Qcc0vwLY+uPVyhQqupia938I49NMrT9U=;
        b=nQ2UGV2bTGFNYIUJusM9bbqHZDHn5rUlQ4ve3OX0Ae0zTqLt0XfR7NCziJpIpZ2DPR
         8iXeA4Cus5qJLrOmjovCsf+h86lj/KgV/cfJYZfa0SSJqHpmAbTgZCmkZuW7L+8/+0fw
         3tpbuNLDKQUTixN9LYkMdhgVvnADX1rxDKGeMkGi02NMXngXVwaYckxyk7X08wbsw5W3
         rNXiaeT8jpbrGluJQcuFBGaUI3G6FSaoyTxoELoRHXeMhO6iMbHLIN/xtumcMblhcLvG
         ITXUgIScchk/2Bqw2ZIRjERhuL8BMhoxYCFIft8Ybe/98P1cQeFlZaNSE3ULZzZvW0TP
         T+Vg==
X-Gm-Message-State: AB4q+uEODtSazMmbjiEbf46FTsm8f+gpj0rrY/D3Xg1sE1BgVUBFqRaZ
	xOErySs6T23XyXJVnrevLSqedRy4z3y/mizIE4VSqyYBxsf4BTEuGNyL2xNHA86zc6uq9zjotlU
	mBN72zqOLVRCD/Lfp2VPASWkdiEIH2qtloYiwTcJKKN/Vznjys896erSiOUvRfjTdCEg0cb8Do+
	7tTXI=
X-Gm-Gg: AZFdTZeEcFGn9gUrhVinVY1CLoL/PrMiLDPfYtAJzFhPe/2o27qtsnrWOwjjKiXpDig
	4AtV9EDEy7fCQtTjcLTAhUNNJEtFg7sGmw7gHugjoks7PQrwRGj/P2M6xEHoS/JpHgNdcdoQ36N
	AhkNSDJ6ztjg/lEwPfQhclQ1UoxOCT0SKfvysHrQthBxtbSTl6rPT5I3HdJVB/ET1iV3APwpCA2
	xg2kP/k9TWIz2ILEuJ8ZMtQldk/gXe39W2nMExiO3Gi7HVIhMnW7QIN8XPjqFX5Jk+/LJMPUqeD
	OtCjFi/w1m8qfyzpXZWvifJSz3axFgEuS1BoCQq60sPwosetQ4JkNUN6h37H++DB7IdA1pretGr
	kpG7MrvsVkgGyWbNYk7P8GxtDqrUSNFXS8fFaLgP8gVwTrlsZkX7s3pkyLT0HV65Rc4Q/cHcFXG
	gxXef8TOvXKiYbo958GIDwwpPkWh8avZ0kv4Kn28jyjusXSKgT2OchwxPvluMPql1RKA==
X-Received: by 2002:a17:902:ecc9:b0:2e9:77c0:c7ab with SMTP id d9443c01a7336-2f42c40ea62mr61681565ad.29.1796903400140;
        Thu, 10 Dec 2026 03:50:00 -0800 (PST)
X-Received: by 2002:a17:902:ecc9:b0:2e9:77c0:c7ab with SMTP id d9443c01a7336-2f42c40ea62mr61681365ad.29.1796903399547;
        Thu, 10 Dec 2026 03:49:59 -0800 (PST)
Received: from [10.79.116.36] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de304sm38553825ad.49.2026.12.10.03.49.58
        for <linux-arm-msm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:49:59 -0800 (PST)
Message-ID: <e1de705a-2caa-448f-8227-768951beeca5@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:19:57 +0530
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
Subject: Re: [PATCH v2] arm64: dts: qcom: glymur-crd: Switch WiFi/BT to
 pcie-m2-e-connector
To: linux-arm-msm@vger.kernel.org
References: <20261209-gly_cnss_dt-v2-1-50502d595cea@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261209-gly_cnss_dt-v2-1-50502d595cea@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1a91e8 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=rMxW1l5hdUYzPf63uicA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: oRZogVr6m1vvBUKTZHbropIAN81pHu16
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NiBTYWx0ZWRfX4KEjZL2vo25u
 Fy0MXC58HVoDIZu7H2YvSDjZ59OV8HOINf82YRm4JeQ/Yi4t1dkzHmwIedcWanQyzpf4ldaJCdu
 liaWOH8BGBjkjuAsm6ivPt9ehSYYslY7D15B0CPFsrre2ef/NH1aVcefqWjB6shG5bBlTghmHUy
 iG5/A16mbo8aDePiWma7VJgwA5dg5L7GRO0Hp3bYnbs6Pu9mxrRnDbVRSM677JgCwxKh6GALY6d
 GkucuxYvhMrYIkUGJi1Y4sINZP3JuVgNcSgmFDe4Hu8zR101M7npj455V+HBSrk1iqT087/kFpn
 I0u8tOJ7kmRf25imkC1YXsNDjVfIZ+OS1ndSJrLWpLmnONsuU6zrdtOD8g1GC1kZ2T6HHj1fsBB
 wb1g20EC8XVzmoXpcROFMgcElCF4NoNL12QM4zDJw+RaPfr/ycFW5fEQU0Av7t/9WsaAA8DcvY2
 QBAv9v6HqPH5vbsZ5Hg==
X-Proofpoint-GUID: oRZogVr6m1vvBUKTZHbropIAN81pHu16
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NiBTYWx0ZWRfXwzYM0uA70Clg
 xoZ6AXEQKUew1n74eYtB8IOF4B6d131vyMhN9T4+H099M8QYWTr5XMWxAfjFgWdUOGEHYaL/Uok
 U0dEzbPRqjvg8o0EMRnSHMQ0oLsKEV8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100046

On 12/10/2026 10:44 AM, Zijun Hu wrote:
> Glymur CRD and all its derived variants attach WiFi/BT via an M.2 Key E
> slot. Switch from the fixed "qcom,wcn7850-pmu" to the dedicated
> "pcie-m2-e-connector" to support more types of WiFi/BT cards.
> 
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> ---
> Dependencies, all in linux-next, address Sashiko's concern about BT
> power-on:
> - commit 7fea07497112 ("Bluetooth: hci_qca: Add M.2 Bluetooth device
>   support using pwrseq")
> - commit a39ac4651e3b ("power: sequencing: pcie-m2: Match WCN6855 and
>   WCN7851 UART BT variants by subdevice ID")
> ---
> Changes in v2:
> - Fold into glymur-crd.dtsi to drop the extra layer (Sashiko)
> - Improve commit title and message
> - Link to v1: https://patch.msgid.link/20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com
> ---
Reviewed-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>

[...]
