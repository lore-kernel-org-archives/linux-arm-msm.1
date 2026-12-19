Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715715;
	b=niNNz+aQjtsFZhwx8KfmD5F+kj3l9I9HZ56CZJ6g3p77WD3uAri+Me63Qut7uOhMx2x1
	 GWR0bm60tIa3nW8WJl4E4jxvBd7PLSeJdLZJaz4zr0IioHG/no64LwoX8+ISvzJIr5i/e
	 h5c6P9CmqVAE8nji2B7U9gcDYzj5lHjg2imSW+YT2ait79LBg3dd9JL6lvItyk2D8fssu
	 QaeZNnjOzBP3Suox6bQMjKJ32VH0xkFBpHJNYIVsioypD9JwhTXG0wgS1TfZq4h9T2Kth
	 xCPRQbmk0J5bVq5oUF7IsAW3VLGv6VA3sQlS0NUInCxHP9cP2OJSRiGRNxuvzSo2s8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715715;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=34qvV5wK1mSCIw4+3P3NyCXblcYYtzYAdU0igrAwcBk=;
	b=kRi7N3dBCeQj4MpeqWLTMTG/zWmz29SyMv1Z58DW5irbS8f89eHay6gI51wzGgOaCfY6
	 hdb+m/UyMP2bTy7kumj8Euz/jUL7rAVc6yPah4yytaz1EUGDFYnPK1AIytmGeEm4fF3dA
	 PGP2TlFzcIyEgQS5S6KWO+7RBEVkBaz74UVtnWrhyHAozC8hgw/FzBe2vc5P89SoZVuxy
	 TGQVnlYscgvA39hTtIAhGZ2DPoSaVXU57Th0agimq3me9By2zl4g0e2iEHSMvV/M3Vaxy
	 Fu3JV7UAS4a4xd3Uuy1CeGoJFm3i1Z6gJBEt8oCNHJ2dTfP3D9WuDjpHrEHdRZokKhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ij2/x2MN";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ZeQ/oTUy";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2758606A32F
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 21:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2758606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ij2/x2MN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZeQ/oTUy
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJJar2v3406545
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 21:28:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	34qvV5wK1mSCIw4+3P3NyCXblcYYtzYAdU0igrAwcBk=; b=Ij2/x2MNdWPX67PF
	MLsZYLlNAgnbRjJDfeJ9Yu+uXEjHC8+Vnn/AAt3sJgKJ05SJ9fJBMzJbPWAatjYl
	Nwmvo377le48/d/LEHm8CdOxFWDwJKI5CX44Q7fXZXsOy96iqbwPFceNBqm28Orx
	pyqr2pqVx41rwh9PUBd9RQDSct6Yn0MrhH+wfFe+j/dDuGSFPSmz9agkGnMh5Coy
	1XkD7HzINqRn78JmOXbirID3io3IpbYx3sCELB+muAnnvHFlHz5Hp2BLc6EdKntC
	TNf5ObnsSdmai5RoqEbOgxVCQuhI5Bvjcar4iPKHujXUCHQaoy5E3/Nma8xKucJW
	Lq5EWA==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0uhupq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 21:28:33 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b8eb69a206so6111737b3.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 13:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797715713; x=1798320513; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=34qvV5wK1mSCIw4+3P3NyCXblcYYtzYAdU0igrAwcBk=;
        b=ZeQ/oTUy5GqWLq8ibO6Oype5ZpJGrT9iZPG4T6T2XUdWQMriqNiFWQPqu/4SXipXb+
         3Oj/z50077GA7hCqGQHTT24TBgVhCqxYtJK49PxiFFZOsuU72v+tVMX/l7RiD8sOT2VO
         3GxcdJGJ0SQG+8c5qs/qNCcKMBlIkA0WO+J8PMtbFp6/5CLpx54oKu0HLbZ6FioKusB1
         e13ZVuOiKBkk50UrT6WxCZThX9crHMx8dOhauFGoFcZMvq5yWD8HOVP2QA9aE5Pem8J5
         A160MbtijgdbuF2iBln4BVnii75mpBDqw13iqr8XA0Keu0fSMWX8Y7nuZh5RQV6EA+lX
         AEEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715713; x=1798320513;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=34qvV5wK1mSCIw4+3P3NyCXblcYYtzYAdU0igrAwcBk=;
        b=rNfUmw+FUMtJzvUbo6JyruCWQ3h+jGnpc6ymqVH9T1HxtaWykswRONo5FamdT7kbSL
         ePLBYXqqp5dkixiXaBPHypDnFyB8AMVPNdekAMMqjlP74S8ryWnF5Wk/sKtZAm6WA9uT
         aXEJz4I0iQEMZ1/ewtYrdujAxSgqQL6G//63+QNwywX6PLFkDUzS787yoIqYtqjDnnuj
         5o11rK5txFKni67KSn/iNsHrsMEANudG3YY81iOeX4YypMG5yZqw0KgfP5bTAus1peYn
         ipmVH2+xh0UP4bi43ev93xXEC3Pl9k4ut9+JlqO3TOF5eFdb6oTfrk5XTvqJNd8oaPDY
         /K6Q==
X-Forwarded-Encrypted: i=1; AL+hErFZVGpmTL+8K4qV9T0kjHRG9hk0D5mYQehqVYygUBCtfDKWX6fa3Hjamj5TXa5YtOKoTH+R2R7ol6Hs3YQS@vger.kernel.org
X-Gm-Message-State: AB4q+uEh8hHTKfNE/rAKe3dJXxPolGXlyfix+tWjhkl9NtBHfR3Vy50X
	A1qzKXFQYBIt1a2QwewizdWbNmDfK2ZC/s4JtUktsIP5fSoblHLDxkr/eX2eHoXJN4WiqHZvGO/
	rNOZd8HOWHS/M70Ci6Jexdvd1CNwPlQ+r2naxyDgoEXQ9TGFNybbPErqkCWW/lv18CXCm
X-Gm-Gg: AZFdTZdCeUFjzB2GAK3Kf07pAlRLvXrYu3AkPG3tSNYhWA06M7c9J9cVw+96oB/GjPE
	MvyS5aRIcrrsmcpI+8NxDqMC4J38gWUTfnytIAHUTvoidxhAeW8wwQA6HD2CWf6kHUATXPtfu+m
	SBx3+ZM0xQO8IQ8urtpdhceftbgcWoYZeYm/01VrZX1MF24deaoyuT8CK1B7bm1U47vbRLanC+f
	AdNOqT3qvBjRdzThb2FCPVFIstvYnMTkRwtBx0NH2a9gduqAvMAsbSBgfVj0YUPGkFiQveRNz5m
	ufrACDTV1a4cXUo9kO2KvKd1geTULdNuktcyWvgPxShd/NgpHAjmbVuZeF3O0VJrLGbJI9q7LrL
	fJTkDnjGU7TaIghQTVx4D4prWrBJl73TwZ8UcFzJu5PJi2UsL3DKpzELZysdMRfLfLbDA7ina72
	weCbLQXv7c513QD9IWA5LuxA20c155RUE9zcx/09aAHpgQ8su+e2SLVHk=
X-Received: by 2002:a05:690c:31a:b0:8b4:c3e0:e175 with SMTP id 00721157ae682-8b8e342d33emr8836967b3.68.1797715712892;
        Sat, 19 Dec 2026 13:28:32 -0800 (PST)
X-Received: by 2002:a05:690c:31a:b0:8b4:c3e0:e175 with SMTP id 00721157ae682-8b8e342d33emr8836897b3.68.1797715712325;
        Sat, 19 Dec 2026 13:28:32 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3d4c6sm12940627b3.1.2026.12.19.13.28.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:28:31 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] misc: fastrpc: Keep compute-cb devices across
 channel removal
Date: Sat, 19 Dec 2026 16:28:30 -0500
Message-ID: <179771571044.86765.13883014140548494683@oss.qualcomm.com>
In-Reply-To: <20261213144138.99522-3-shengchao.guo@oss.qualcomm.com>
References: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
 <20261213144138.99522-3-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA4NSBTYWx0ZWRfX9wE3E9ZtDrS2
 aseetsVHoiNYUEMNcLP25EzNmS52fMihYh9okrc9tXxCfQg/3Jee7FNy/rb0lQxxQb7Gp9pj688
 X2xw5VJUEXv+yYQpgZCPzf7W/06NYzwz8kbfR5+KhCDu29QOTlWcbQSflYHQVZE+M/wIICk5mo7
 7M1OKfhQYsSe76PE7QTZAOtREd0LeIKEmBpVjh6nBy9Tjxx+BTYb7Q0XuyZfBFNn5IRuicC74Ah
 0qrW6EA7c7BqORFstSYMSSxAeoWPwKz0JlhraoPAIYgClyotKtAmHTCfOLBxL1r78EJwwr3gZhM
 E3YDkUAhHOIHNZnMS7l63JcdGyxWEY9z2zZ9BWd61dh2r/5fxIYiZZo2vV+ofUVnvqu9nkQ3h7/
 krM6BPopKQxeUrsENleBtE4D+xpZ3fi5sBa0Y/MDU462oYrQF9/aEhDI++24tMdOBptEqiQP5ZU
 XscQb9QSzI+fXZxOvsA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA4NSBTYWx0ZWRfX+VVRnB6vOBMz
 7XC8/R/I5Edj/dVyhb3kF96CYsr0tWfmd3TFpdcdHPoG0EzPBBfkyMiA/7JeOIShIXs8l9LGzvy
 yWqSCFer8KL0gcRPbLZRv0qlGHAW0qw=
X-Proofpoint-ORIG-GUID: h7Wx-DHjaf_B_v04RSs_iC2v0tlk9EV7
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b26f701 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=u6Py0tYC9dqGaUU-lAQA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-GUID: h7Wx-DHjaf_B_v04RSs_iC2v0tlk9EV7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190085

Tested on Hawi MTP, backported to a v7.4-rc4 based kernel, by crashing
the CDSP during an HTP inference. Without this patch the kernel hits a
BUG in iommu_pgsize when the client frees its fastrpc buffer after the
crash, and the client hangs; with it applied there is no BUG and the
client gets an error back.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Hawi MTP
