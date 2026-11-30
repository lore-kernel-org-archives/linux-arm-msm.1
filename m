Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060490;
	b=WT9tgYo4PlipeFMCWUI773SabEz/KjCkDH+BXWIfD0sfikO+5nE5rF9awNG5VGIIVHgN
	 YwlRxba2YKsbCJoD+xFAJBCb4gtfCie/9XHUWal/kmXNNljhQev+3Jgq82vM4PKB9rMRE
	 ZwsmlxANk1y/kt2ImBF3hDkT/9Xuez0bSr+gGa7ZZABTCM6ly5xmdCcUqD82XAXzxFtrg
	 zAkNngk2lt2LdhM809VI1CCAUujNMkrrxr6VPJA8wjLV5VBdyrlZcb1tnbUV3v9vcCNDS
	 aRpUpneEWnsd3t1gdGjPDHNx1j9V4+Ud5eTIK9HvQVuLEsO3juqMwzbi4Rrc0Hui3rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AWbJxD+GBO188SOfRR0xzHeRVaARQN81yXQYs6gWDgA=;
	b=jhVqVLfJsMxcYuIiZ+RdVC0b+qnnKYtZkWTJ7hPYclMC9mi+ZbiquNbz/hATd8ZH/f3L
	 iPJ9iIHXW1keCx819ZNeeFpD8pfQL7ZUe8Wr3FBqPwrXt5s3IRO5pvYY3LPqF0Gv/mPUs
	 J4fz0QLbbxm1cvv2OsQG5fg15v/2euo6TlxrDLyRsYZYr+/SxuV6XRvMGx8dalIt6g1fD
	 RizbvKm11rpI+kMLnbkhZ2oGqxYPnx2CV94ZnH2yfyCjhVKYCN2snA4bAbjglGX9auI0T
	 PPG9iumOPIWI4S2uqcYldGiXBCyADrz56mJf/GG9uX+pW+5b386f1KTIu5PulyKO8jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FaLSuDLt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cXYv6hJB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92278606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 17:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92278606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FaLSuDLt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cXYv6hJB
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjrWC4051659
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 17:41:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=AWbJxD+GBO188SOfRR0xzH
	eRVaARQN81yXQYs6gWDgA=; b=FaLSuDLtwUmCBkSskpmpd4ZpAah0wKJcqLyZma
	IgUo3owZyx0WuvVIDcTFXhj2yxCenVRoMyqCUaPAAw4W8oVd+QBNVs2dYq86zz27
	ZIHV9xqOdG/jLNh3W+Aphc9jGp3P3ULOeu7gSUdYFCg4XSfsr7Bh+18FqYMklzw5
	fBbtH93Rap0HJEJQ9d6LDPNVsVCmR4R+S53g7TT9a3dHyUTonfj6Phc5vXBkejor
	Yfn7+Zmu+pxXs6og/WY69diRjFR2s5GKPAGHHNs2iehzjQC13N02Y5E9zGfV8G79
	MS+yEpc00d58r4vFciE7An4/7/54yVlo0g/3jOgLNVgkpjkA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyhkjm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 17:41:28 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-384c78aa0dbso13261762eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796060488; x=1796665288; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AWbJxD+GBO188SOfRR0xzHeRVaARQN81yXQYs6gWDgA=;
        b=cXYv6hJBpn5tUwxpUbvKMdoC7Fzb9Sp5w1N2MqCABQFPsHD6DoS3HKMftBlmVdZAW/
         QrNTGpsAQ6nt1A6Th8gv60y9CBRfsprNQbkReyO5EJtCSssOCGec8u4VvfgNCKAKbtTE
         V6zsn0LZy/auWLIvGuppPpzaStJ1O7k7d6VT/tnhVgjXhCHJ8Cga1mHIfDmDwsNxOwOV
         ymJuETtkGR/GQ1X8k6wAj1NvGjnmmLJAJt0mFjWu3L11D6JGQB/OhxHDQoifNu4QRFwL
         b0RO2PfChc2aGMzHP2dSKgt/IShxQ5i93IEsHEbhgdTK6RabQbOxF0vymAtPApl6iYQ2
         SXgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060488; x=1796665288;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AWbJxD+GBO188SOfRR0xzHeRVaARQN81yXQYs6gWDgA=;
        b=Uaehc4yu0VBWbDuf2u03Km7nWnt8g+lB0ZYUrzA3/ayaDZfzlVPglXiTj3rtV7SzD9
         u2ZrGptAIlQVJhM80NNyWMQg8hlWehUfgVu0b+a4QfTSZKG/uZKG5/bYr30imB8vMRlo
         cUSv8SK6ivZlKWQ+BHAwQzNOZglsVPowUlyC6yViztfzRg/Pq3g9R6FuG/ed/OqIkdDa
         Fye33/7TRS4P1vacZkBCikP1qVY/9qfxgyyH7wueSasYj6+a4iT8E54wOJxV4pj0Hv0k
         c2zAYVivlFooa9kOfVCcqvhJmROa2VIdszAYP88y8fPIpli211pYzGdrts3dn7aLupkm
         5ofQ==
X-Forwarded-Encrypted: i=1; AL+hErHxhL0CjKHZQ56ca4ckwRXyQ/ME82sV3J8tGbdMuzZa7r1O6ZssLuzzutWvPxwRmuSyi2vHlDvbzv2lNY1k@vger.kernel.org
X-Gm-Message-State: APuU4Z+WjtEcPV+KNaNx9DA3ocN0ebXiZLq+dHXrFnVC4Nc7C98QGTmz
	LxXuwr8NKxtHfnT660mCHhu22pwZbRikV4Zzy1D+uB6xyqWi3tjAOzBV9dV7G/B5KWu2pHfw9y9
	K9xyo/xb2ZzxuHUh+WSRxGD5LtiBsRKimXIc7RR5/P0CdWpfel0QTG6wWv8r/xPB94YxDO+2qHS
	U4
X-Gm-Gg: AZFdTZeX3Eeyk9p6ZLt6KV9n/0OJYYVeNR0cSMgEh8TnnRKqVp3JIWDiR7YWkMMcB5F
	SP7JxqJrNajpznvmOB6WOL5UQ06oAAic3C+1JTompp9SI3qwns5a/1MaIO7EubREBwYoFeh23Yq
	BdeIOmlBIx9hCSVCXQVKO1sgZWVopDfb8yUrqfWFMKAnCTHc3JSoOAkLuLBJZkeaTsZaPK1D5Vw
	cTCI0Pv8b36JF3N+GfbRNV0YiY0tlyGBXd0EWkORc/OFPMBxPz+2zU4RAE/i4xEi4Y/mV0valLA
	ZGWnkvj0Ny0POVUHx5mD9e6a5/YSmPW3ZUd9xUZ3O76xYmwtGm9rkbqAagTESRpvH/e70r6/fIa
	wQTcWeyH+6SN5a3gf2j1rgS+RB7Uz1Vk/2M7JK8UsLjy8tCdOQfS/YARdmQeKzOS3uEujC8LwRw
	Bepi3cUPP8+Ks2MM+rTZp2R1rgQhv1vmBkjtwPEM7xuaQ=
X-Received: by 2002:a05:7300:dd46:b0:385:7762:e1a3 with SMTP id 5a478bee46e88-3857762e729mr31943213eec.24.1796060487965;
        Mon, 30 Nov 2026 09:41:27 -0800 (PST)
X-Received: by 2002:a05:7300:dd46:b0:385:7762:e1a3 with SMTP id 5a478bee46e88-3857762e729mr31943198eec.24.1796060487456;
        Mon, 30 Nov 2026 09:41:27 -0800 (PST)
Received: from hu-kriskura-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm124156668eec.10.2026.11.30.09.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:41:27 -0800 (PST)
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Subject: [PATCH RFC 0/2] Support dynamic icc voting based on negotiated usb
 speed
Date: Mon, 30 Nov 2026 23:11:11 +0530
Message-Id: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADi1DWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyMz3ZTKvMTczGTdzORk3bL8ksy8dF0zC0sLQ1Mzy7RkEwMloMaCotS
 0zAqwodFKQW7OSrEQweLSpKzU5BKQcUq1tQCCexKDewAAAA==
X-Change-ID: 20261126-dynamic-icc-voting-68981569fc40
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
        Jack Pham <jack.pham@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Peter Chen <peter.chen@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060483; l=1608;
 i=krishna.kurapati@oss.qualcomm.com; s=20260707; h=from:subject:message-id;
 bh=Nn/q6QuPTTLaR0NF389gqIFP47hE2T2pBUZLGlFsEZg=;
 b=zgybhS8ZsBbh+RPVKauqotbTmPkIc5Vj1KTIKwITIJpcGHqCFg9GuaH3tA7Okp9DoLsWzO2ub
 kI37IogbippDk93U9Sq7vEdRs/fumUKj+n+e9RaGCEYTTKRgJ2SbWQQ
X-Developer-Key: i=krishna.kurapati@oss.qualcomm.com; a=ed25519;
 pk=6PmiuwGCdov3wRO+bdmRlRxRtmJyDKz3ED57LLPVgds=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX4xpYHt0EoBs3
 +DvHOhwwpdS9TD49CEiHKgB6RARElal9Yc4b2xCzSE3cZbevtwomdC8usqmyW1g0+uDWMCkTY7l
 rQ44/GefbAPj/XSf2eUKq2bTszPG99/Yb/YucjbKCgPTD5P8Osk8e5tvw/vdKxdlqktaHFh9/8/
 iDi2W0ADM0+1Wi2gVXCITwt1fre7V1MMEKweeIfs+n1vgHKw97/Csc5IiZPBlE16X3ZfjNwHh7i
 htZHFN5qg9U4M0mH750jRBt5n6MopFyPdEYnE29lgJ3sXsZUE5AcuuZc89ZPnJrt2eCc2fty4kK
 o9jmkAkt6bOs8Sk+J9o0OrVyGSiBn58A7jLTtZ8YlhKZ4l5D6NSq/JJbEl+7DMIHxSAYy9TBkFg
 rtGnq/PSlHI0a7G2d8fughk3fPTdbYZ2bCF82P8boFewp2XnbfrdeDp1beqe6i7Y7tS4zxz34TW
 Jlc77kWwIdjFrO2rrRg==
X-Proofpoint-ORIG-GUID: MrC7I0MjoU8T448o4A5pMEf3lkE3KgC6
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0db548 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VcIqz7rIA9SKr9RYLWcA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX53YFfbI/fG2Y
 rLxXwPyDnTF4IsEw8HSd3F9wwWtxHfGCe2utRTMTbptWY+I9QvBpn6XVZmS4QUPfHXSn0LJeMmF
 YqpJbO1aSdavCxyJrnpIqGjnFT3sApw=
X-Proofpoint-GUID: MrC7I0MjoU8T448o4A5pMEf3lkE3KgC6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300070

This series allows DDR ICC BW voting to be done based on negotiated
usb speed when host mode enuemration is happening. This has been done
on downstream production builds for a long time to conserve power when
in host mode and high icc voting is not necessary.

The implementation also is a pre-requisite for a multiple other follow-up
patches if the approach gets accepted:

a) Core clock rate is currently static at 200/240 MHz. This can be brought
down to 60MHZ (or whatever hs clock rate requirement is) based on the host
notifier implemented.

b) According to [1], the qmp phy drivers need to know whether the device
connected in host mode is a SS capable one or not to enable autonomous
mode accoordingly. The plan is to remove unused speed suffixed phy mode
enums [2] and ues phy_configure to inform the phy of the negotiated speed.

[1]: https://lore.kernel.org/all/20261106082716.128968-1-tapas.rana@oss.qualcomm.com/
[2]: https://lore.kernel.org/all/3de365a0-4632-42ea-8a8a-5a4765945a76@oss.qualcomm.com/

Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
Krishna Kurapati (2):
      usb: dwc3: qcom: Refactor DDR ICC bandwidth setting into helper
      usb: dwc3: qcom: Vote ICC DDR bandwidth based on connected device speed

 drivers/usb/dwc3/dwc3-qcom.c | 118 +++++++++++++++++++++++++++++++++++++++----
 1 file changed, 107 insertions(+), 11 deletions(-)
---
base-commit: 90d6263e867be7089b3d3323bef8d2accd327c77
change-id: 20261126-dynamic-icc-voting-68981569fc40

Best regards,
--  
Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

