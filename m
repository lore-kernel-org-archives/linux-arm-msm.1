Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422215;
	b=gZBzjaCCD9QfAyWe3gFYhADmYBKb50bMxy18UXX2+CDiJTXhyqD/8dSs66+UOAn041S6
	 bbVRRa/7cHzYlkNP72C2VV5q8Rc7v0ZvRZcHi6PuLF/k3bP/MYgkfTEXXH7j1Kkr+l3gP
	 a3W6gNm7kR4oyOnD5vTHl62iXE3+45DQWuAiW+4OX6dVzxoM/i26XPPc14iPNe/+D1C8A
	 ahZWu9cMfnOyoYG31uCC7xR8RkMETNjFYjJdnCOQYNSL4Tr5lxZeSlvLWziTAxe62s+LM
	 3Q7SzsDqJ2RnobV67UviTuKYb1R6oW7ojYFZgzjvY43w356pXPWIrwM2Sqs7zMthwDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xZCkrUloKwiko7Pc2XME+p4JN/ENLn2lWC/ETPpouVg=;
	b=ncfNmKwttdJ/j5OExgt1GqJWh1ZDl6zuxoHF4SQdEP3d+yzfuxLV6Abh+Dzg46dbsAM3
	 JVXggUb5rPcx/CLhYorQ2CVGeMVgwn1Vu9VE0mb0/kSZID6bPUJmu7DZBTQeDcBVa6bsi
	 B68l1VSr0vMcsSu3Zu3BfiwduPM5oBIBBTbyl3JzkQ1ufYHE/7gibX+zN/OD8YhIqZ/Wa
	 QPncDpRC+41P/1lVnLZB3Kq5z5NxucyRnL7mjX19l7+4c6vJ0L6Y5pc3sVB+YT1TijjuW
	 qkr/m+aYEUndu08NFL2RW4Mcroqxsad8/TAz3sxJmoExvBfKSZm9qalqpSYTX/Ia6sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pop23TC8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OtnvUOsV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B38C606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B38C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pop23TC8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OtnvUOsV
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbFsH2331054
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:56:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xZCkrUloKwiko7Pc2XME+p
	4JN/ENLn2lWC/ETPpouVg=; b=pop23TC8nzXFDFwSXnoMLvyzVyuWH5AeTvC96d
	aXXSU+M2J/uifmIw549paO5/bdq4t/Ub1PPD/TLD3GS0zq2SGvRdVn3BEYM+oLAi
	W0FY2ZRXIhATocz4YL1Ev6SX8bg+Hoz/BtG1P3JTJBcuKGwVJFzckW5Dsr8OLKZs
	5giGKi7VykZLdGwmilavBbbc8oF1GKAMp0YNdrvZTFzo+4/NkpalnTwcutZxI2ma
	TKSSEOk4BP2SKDWPOdNp4Rvc3A1+jufpqJ9FczuLZibjfhzhuaHPUfuDdLdAjZsE
	U5MaTiYDeDreZRQx0TrsUxOcGhROLbwMjgtLF8Ix7hdLdnCA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53mj0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:56:54 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d53d0bd3dso25678511cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422213; x=1798027013; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xZCkrUloKwiko7Pc2XME+p4JN/ENLn2lWC/ETPpouVg=;
        b=OtnvUOsV6if7SSj2+PqmVCF3KJRy20e8H1HvHNbXFzb/mVnkhgNoFTRCxRHm6UFCe9
         hPWT1g17xA2OM1eykWroZmZmHBOIEqGvIrwynbZnB4R6vI++4u2Z/IOmpCP1mvIiPvlh
         La2/ejJPSYglVRvyrtU5bRxmhFCTBuqydk7fYF/vvfZsw/YUmoXqzzuEoxSSLBI4AKUq
         0pjfsu9GWKt2Y5Z2B7MJhhjf8OrNhfZQuidRHSIN8FfbvJYtfVvMWD0yoQEtwP0VkmTq
         LBkWma6CPr//Jlj0IRdlZZ/YQ3vkMRz01O3cWU7i3DsCZAfs/rcDAXwM2OGBxnSRhXKB
         PwwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422213; x=1798027013;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xZCkrUloKwiko7Pc2XME+p4JN/ENLn2lWC/ETPpouVg=;
        b=LWFkYQ1eGB/1efuLSd8fz7yonCbg7vZwXTfntZ/otLOFK/TZpr+ob0KCaqxq8YLLDK
         6ZJbAovFfAVI1reJwlXzXx/+6QkAnUIXbVVErjAavkZTbS9hDUJ06c3+9IbE7/hZ59LI
         BG6qyyA62M0MhwkLPbNAUW0OfsBc363Yih8RhEc+aOzMtnKF1kPu32x1azZEPm0R9f20
         Nt0uZh9DzuqX+WdSuMkHSOwcPDLqTnUr9j0VrjnxgRnXZqCvKgwEjkZ4ZvX3xCrXmkW/
         hBMY60DNJNFoFd1JEqp0lHqmBY9SOa7chv/jxDWID9mv2Rl4XtSSYfbbNbyXwprEJ/PV
         yz9g==
X-Forwarded-Encrypted: i=1; AL+hErG0DM+4DlWQxW8FlBASY3qO9uJmsnN/y4i2DQREhsv3IT5JR4Jm5UDVDHXribAua2xIJ0xQ5iB2bD0vbDS3@vger.kernel.org
X-Gm-Message-State: AB4q+uHkAxSvuPpT2ErA/Zlr2AeEC/i//6EvbsYJSN7AOPUuGCstBo80
	9V5NwFpWHbSsr8vJrQ+mVD3i4Iq/fbf37ODWmEyKFhYAEkvXPU4D8mtvJWT/ormiIknsma8YcfV
	LziQGslHgrP0iXRMljwOXPTsqr1CscO/Pv4oD/bG9gHyTxGubD4Y76XpcNWAXdZxiJzEt5l15vZ
	ai
X-Gm-Gg: AZFdTZdiUTTFmFXGM+CiJ1bfwATuDiGfyb9yZ6KSnRkFWWJdnMeePdGDAryr7RNj20A
	w3flCow3TvjoDU82edQ9RBnBB4FsTeo3PLaWksfTMd+TFl4CuZ7xGzA0/8gDWPIkfsBiAwm+13C
	+7DNKKX00pwSwTy9BPMsyAD+ZaizGTMPUsTQlIP5bnU4OHpFN3RpMmt1GrQLpRX+CwNaY7KxZ8g
	XEHyNioZTyJnIoS9siNhuttVAekkTv+zi7VQfWKoo3fqgDoKyPs/UekvZjUZE39rDoQ3NCnLOUD
	s5OowJs+kbnSjHTdRVZ+SKkeMgBXQgNbD22bl38pyjzEfM+2eduaY4b3OdjM9ktceS7pd/BZqKF
	t3eIoP9QJ3lx0RjzxYJJn6uW2iL7h6RjvK7Kj5c8KgPdn0rbdDmNR87zD6NgOIWiVH/7daYMMFr
	W52hPBoSwhzY+M/1NEAxTAkIOiRwPpz6Kzq4HkvI+GtnLlicNeZOLyICV87GUQSe5Kfi8yfyGT
X-Received: by 2002:ac8:5d54:0:b0:55e:2f20:a99d with SMTP id d75a77b69052e-5603fe27288mr25289541cf.40.1797422213482;
        Wed, 16 Dec 2026 03:56:53 -0800 (PST)
X-Received: by 2002:ac8:5d54:0:b0:55e:2f20:a99d with SMTP id d75a77b69052e-5603fe27288mr25289261cf.40.1797422212961;
        Wed, 16 Dec 2026 03:56:52 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c5c9sm1167706e87.51.2026.12.16.03.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:56:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] soundwire: qcom: fix the link loss on RB3 after
 runtime resume
Date: Wed, 16 Dec 2026 13:56:45 +0200
Message-Id: <20261216-swr-qcom-clock-stop-v1-0-7ce09519540e@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAH18ImsC/yXMQQ6CMBBA0auQWTOJrYRErmJclOmgo0ihg2DS9
 O5WXb7F/wmUo7BCVyWIvIlKmApMXQHd3HRlFF8M9mBbY02LukdcKDyRxkAP1DXMyENz8q45euM
 8lHKOPMj7dz1f/tZXf2davyvI+QNkU+BmdwAAAA==
X-Change-ID: 20261216-swr-qcom-clock-stop-ef49da43d1ad
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1285;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=XypTkk8PHP+T7ZRkn1AJKoOK4k64TUnBs5CeWuV7jhs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrInx/u4QTYJwje23knHK7bNOtv7DfVlbT4O2F0
 w3YZzerDkGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayJ8fwAKCRCLPIo+Aiko
 1TbxB/9gOpaCtTQbbyYurFClmU3IDEPm3y5sen4pGH+JOa+hwaUee0Cs9JUIVMwvxVBrnoQhWth
 rIrQlTO0bc8KJ+U4H47YHlwQm22R9obdFHyvC48QLlaYhNr6XZOCoWCp0gQMOjxG/keT0NpEXCb
 1KAIW2QfjFswn+r3a/k5EPv9u9lNkrUbHkLiBqM3tTcKwKaDUWEe6dMhlMrf9kj9MmAy0t58C0l
 zoxw2HiWdFAcsDMgUcgoXh7dEEqM7A9hITmxLytV4k7TPN4UNzrrbMKZRXT9Ay+Up5xCILuYqSU
 lEAvdMuQWdOtgsdhHLTE3YCXQLwtSZnm8Zl5CGw48q8Ua3T9
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 4SnZPQMDvhWtWcJ82ISDi2uDitlPfzDF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX9/kGc6rAiVom
 evXyauAG/wEuBCMToETo5+TazbCl4HfxFe1rlf+4UjFX9Av4nO/qsWzik0pBWOpfQV9NetBTHXX
 zkkFZ16xFYy5OZhodow0ybCWaYOAm4k=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b227c86 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=puTrPNEzAgD_wdQ96DgA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX/RN/Ik8/QzZB
 rJK71szvwYPAgQu674mdbI9yhBCjp1m/Pt8Mv22/CLJiI8pPhwvMv9Yp8kj23KLDrtzbszKcJ2k
 scfkNO9BQInXrYfe9pNfbvlVWp/r0YQglACTvXmAfEBl/+vI64geJjwZiMvQfaK3/ynNoLMj724
 zaXbpIuDRqujxfFGtROjHUudSMg7OkqpGC1p2fyH20CnUCZFiTFCu0YxWj18f/VO4AMWW/wtkvY
 nDmCHKO5eyKr1X0B/kQFjfLU8Ik2BQ7al9hW9hNTW7pjKOkD0UfOONu4D+zIk0iDrkVLnse+Nhc
 yux/3v5frQnIXx2MwreUMDW+tF66R2sDOopKvrPoqNvD4kM5vU/RIlRz43O0AilW4DxuJ677FKi
 ygRfpgaacKKjGPdHFPMkFwbBaJPTWUl16Hgl3/nu4zveqIdtX9ks+fytxiL13oE6dfciZ7euQtr
 VQ0ekoLUqEtAqaVeV8A==
X-Proofpoint-ORIG-GUID: 4SnZPQMDvhWtWcJ82ISDi2uDitlPfzDF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On RB3 the SoundWire link of the WCD934x codec at times doesn't come
back after a runtime resume, and the WSA881x speaker amplifiers on it
never attach again.

The controller decides whether to stop the clock on suspend from the
last device it enumerated. A device enumerated before its driver set
its properties, or one that isn't there at all, makes it stop the clock
and skip the reset that the WSA881x needs on resume. Devices that aren't
there show up because the registers of this controller are reached
through the codec's AHB bridge in two steps, and concurrent accesses get
mixed up; this corrupts other reads and writes as well.

Tested on RB3 and RB5. In repeated runs of the sound tests on RB3 the
link failures and the SoundWire command errors are gone.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (2):
      soundwire: qcom: serialize the accesses to the WCD AHB bridge
      soundwire: qcom: decide on clock stop when suspending

 drivers/soundwire/qcom.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-swr-qcom-clock-stop-ef49da43d1ad

Best regards,
--  
With best wishes
Dmitry

