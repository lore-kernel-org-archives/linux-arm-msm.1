Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402607;
	b=eBEqqf3JFwrnFCe9z4Bw4DhRdiZezEdRFZ3tKlTaay6bI7cMbIhvKCKyF7lC6OjKHsZ/
	 yiWMDWSk3CQwscHJK7HEs9ibAZDpeiIBYcrMU6K5qsHeKO95cI9RNWpxAMxo2rYqBcGGh
	 wCjfAybtuf4nOWtfm5UqJegT8S7bqjd0fQ5I/jkmTnxYn67ZsaFAh3rTHHfXa+vq3Jr8s
	 6UwRhOr4GhEGxgnMQKN+QcNAPUhcSuxp6b4cIZ0mfi+KlOkIRSA8e14gt5BAYuzn08bSZ
	 lr4eoNZQk+/h/LuBrNyOK7L7hbA9IsvorlabYaZfAylMUePt0jd2G/66Uj+dfOBztDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402607;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=99R8js0SKUybkhepSFQ2criN8SHQ4vMo+Gt5EP3JBXA=;
	b=RY3lEsFWqnMevsExeGpxdVBpSf2Rwyl7oTEibgzRENHR0KwTCwpS62v1+6/oZCom4+Jq
	 sJ1J9cNLRC0p0v/jqrmnasNdX3tMqlBOngxH3+FVfo/+caUITJB7Qw6HYw2fTx8RqqJXU
	 Meu5bb4kV2Miw5EqG31NfSQu8OFsiZM93ItBO6vuIhXy9KkwArpbssNXXRBzXynXxrV6u
	 JkBW6zsxxsuiEaCnmyMAUCBxjRocM5GAyWqtQsT85BAcx1qOAaEoAkull5inB9u6/7lkg
	 lo+sKmLqzNloXGvqbyyuVK+CGKbzREKrla9YRVxL5Av3eQ/hCr21hzrt5SDVJO6uQMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VOXbxEvZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gpisyQYa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40817606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 20:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40817606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VOXbxEvZ;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gpisyQYa
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRK1Awb4051440
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 20:16:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=99R8js0SKUybkhepSFQ2cr
	iN8SHQ4vMo+Gt5EP3JBXA=; b=VOXbxEvZPKya9ULWZeyK4zvk9A3nim2ruFBhhK
	8AIy7ey/r7wfofmMtcw+XqeyIRzy9Jwx24Cwd64RdsHCY3vL+GXbKqxdW0e34oLh
	1rf/DV7L3cYSgLWMHket4FA6mse8JL5fQLAbRFZXvNLudafsvFv5GNek8eSbCYub
	s7wgRkv3tKqDnbL8+y5Kg3HsNc21aCedLX84XrpB1KRUHkGF/boZzjvxGAhIQiK6
	XEa3XfwwGxgI1gao2lW83bFcXlMwL5Xo6PsNQ+1d7W8VLHrAjPG1i9wXX047QQsf
	WJSa93+6siZZ+1yfCiAbMjh8V7hnp99JvOu1xw4vUiryP2SQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfk19u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 20:16:46 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93909014c85so964292585a.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 12:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798402605; x=1799007405; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=99R8js0SKUybkhepSFQ2criN8SHQ4vMo+Gt5EP3JBXA=;
        b=gpisyQYaKeMSgR0MRD5+5a9aLv0KVGG63bmxrF38JW2AJBOHrGPK8NGj1jXQFDBuW8
         n/g0eY1m5VRpd5Dvl+3rYWUuIB7HH9b10Vk+eWJOgLxajR9YoZqgiqa/1cJPj6KuSeHK
         l9C+uzCYCc7TDWBc/28eC/t4mamXlsx0TX7p+k6u0CyODdTSG/FekAIm3J9Xeq5G2nwW
         +/c3n1HJ+sB9jm3rixnymkvlbL1zlv9ZhPel786IePdJEHPlCxd3C/3EjjEU9jJlcxrj
         Wx24qNkWOYWMHTOHtwm40mmxNNAIIpc/2y96sanvvzbCYpe1QevTQw1bAb8wllO1FA16
         Zhrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402605; x=1799007405;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=99R8js0SKUybkhepSFQ2criN8SHQ4vMo+Gt5EP3JBXA=;
        b=Kn9wjN6x+ROt9ePGMs3PBqkAnDnZ87FsAKidAuD5JPTGdmr04HCULwLLQ/xTylo7WZ
         yD+oL34+9zYFgmZBaVUBdQ3FofQ74f42C9WrMschAte4ZGs6CdJ/7516KfGPCtJfM/qn
         WKUvH6n6cIeWpF4CSRaBxDTmgWa7+79gK0sL27IuBGmcNzBgxy06sD2a8H8x9vpYtdBC
         5xuyFxz1gsaAFjb9Krb++nk86UiGEe56KCHVieZvGCrPw2/Ifr+3Qjcgraz/zy6q8kfd
         mPvQtq3mKDA3AvmpaSr/1LyTuouUh9wms0abAjS2OPMYLX3GEQ3AviK737zLYrFsVSvQ
         E15g==
X-Gm-Message-State: AB4q+uHVZguX+YWJ7pOz1kLZzFtmLNKVcj+xdEzxp8Z+4X5aj5SuaRea
	pn5McGWhbBTjbQ9GgMaPBfkSatOPctd8jyEW/JkHLWaBgp6avlItTKs8VMBHuv2iuMWveZhktf0
	y3KVmaimfqS0HFxtwsw/2ik0JFT9Zi6z5S3CacqBb9TYc3NeH5ePoMKFrFiNiG19HPdQp
X-Gm-Gg: AZFdTZf4zVnPMZgpL8TMLkspdBpW/i2TAfaZgD8ZFmu6r0gQSiahYra4zrBLyHv0/9k
	XR0Z+wiCMRJ8+dgU4oUHNO1H90e7FOA8FrLxDGT6ln+ptaHy6OJWD6jKmLdQqqgfxVv4pa/ctLQ
	XK//h0KgDOELjvWPoEYls/EwgDya00TaazxkUJuLxJ0ds0lssYcrpPEiZdc28eA/LMhChoRkSNK
	HopajssntBJTHQKqAG2vKc1xEZAe3xAmuWnMkM9ceZQVXkpXPyNo+cbg/+arplLNmTG2xyB7eZz
	3nX5SLqMDpVw34DbQzGLOUAPs4suZHqETrsmP1emBv/paAHfPuXbJP0qc0sgNC6HS/5nziS4xz6
	wFRz8df3/CcamU0bm59tnRgUdFUmIvys4wTPEfNbCmmaskFLZR1FALSMSf1uI8tfln7UyKYnXOE
	VT4TmS8zed0EZWirX2cTLUf8mCUGJoPyKPTnRqXjpK+o6NiPnHiZgyklHDlWaYk1VHzRvkX2FW
X-Received: by 2002:a05:620a:44c8:b0:946:1219:89ee with SMTP id af79cd13be357-9562c8bc960mr3269893185a.45.1798402605336;
        Sun, 27 Dec 2026 12:16:45 -0800 (PST)
X-Received: by 2002:a05:620a:44c8:b0:946:1219:89ee with SMTP id af79cd13be357-9562c8bc960mr3269887985a.45.1798402604850;
        Sun, 27 Dec 2026 12:16:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d413680fsm1989992e87.52.2026.12.27.12.16.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:16:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] arm64: dts: qcom: sm8450-hdk: fix WiFi reception and
 board data
Date: Sun, 27 Dec 2026 22:16:33 +0200
Message-Id: <20261227-sm8450-hdk-l7e-v1-0-1fd1383ecbf8@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACJyMWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNz3eJcCxNTA92MlGzdHPNU3SQL41RT49Q0Q8vUFCWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgDdirvlcgAAAA==
X-Change-ID: 20261227-sm8450-hdk-l7e-b83e53ef19ed
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jeff Johnson <jjohnson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ath11k@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=788;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AKMMf1gB7q+vfO+pi2wNQZrU1Bmuv1E+KMlVgb15v5A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMXIkPl97GhDWol2GAXDNPniWo/qR6h0y89ZXq
 ijcbtQYSTaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFyJAAKCRCLPIo+Aiko
 1eRdB/4s9KXpJ9QxJ/rB+wdsU5j4GUAgGZZmYLGy1rBIrDJJRf93hFJ7h2Cgmz1OzjKef/25AnZ
 Nz3T5GpGIJRnb67rqOQPVrMNMF7qw/5b1VJc8j6wklrUa+vhX/vrr13gYnysqgDGEnL3pd86JoB
 wIAbqDaAkcLbd6OQH9qNx4PRnjJYy6RmbAvLLPEIzkNsv1AlvAxrzaTKu0c4y4bVPXjXmqSF05p
 hveIw4jT2BW0GjsABvoygsMK26C3lLekle+PB5x+r26pkxI88mvdFolyTSNXRMAtzUZMj7RR0DF
 02VlgQ5M/FIZFtgEWls42XtkjOFKmNo/zE+Bd9eH+LxSDiab
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4MCBTYWx0ZWRfX6zGT0gUdk3OD
 Zs5/TUqd9p6QgbUgnyj5SqScigQeYPEN/F/i9lzmNmpRvhjTRHQRfw+BbipKUyZe9jB8e4S7/aG
 CuV+WH5dpYiHQ6r6Z2+TxRz2P4BJpqAuurbJXpH4kWT2OV113d13yE8wzfckT/c33XBYuQBVLp7
 jLpF8DQJrchexZ1N2STl/ZwgOZpDDxHDv5/zIDeyVZzWRreN0IozxLHfFGLI9AaWJ2KsHaZoiZK
 2iEk+TAo0ZXiISLojHCOAlVVw5BXKUdnc7JVrRy0FF02BP5qO8bnnOK/LreKhqdj625lYHDq0Z1
 cM3z/fsItDT+ZjK0XaUtqR0r/G1wt93tsnnEsMWT4HtTyf/foemUl2uuKBF6MDJYO4MGSZ1fkfG
 LxrBMSOGFZSRHL81T+WULWSlCx62wCFzoIBpkShDSYoyqXW6cCHvQpSdyVipBrnBrUhn6J9AsSn
 /jcALwrvpKiJSSv1LlQ==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b31722e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=fAlN0B0Yb_kh15LOX2kA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: -WThK-QG0r3sdgaqa7IGURmdws3W3buy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4MCBTYWx0ZWRfXwSmihK5NsSWd
 ZfhPRIZfCVlToWe3aLzWIOt5mOsflEDRg7/YUIUxdeP36AjslSQUVsYbvJjtei4Y9x5zxXPTgg3
 ZzHzPUjKyyi19na59G4SeYaUyOry+nQ=
X-Proofpoint-ORIG-GUID: -WThK-QG0r3sdgaqa7IGURmdws3W3buy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270080

WiFi on the SM8450 HDK has very poor reception in the 2.4 GHz band, as
the supply of the RF front-end is not enabled. Fix that and specify the
calibration variant, so that the driver can select the board data for this
board.

The board file will be submitted to linux-firmware separately.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (2):
      arm64: dts: qcom: sm8450-hdk: keep the RF front-end supply enabled
      arm64: dts: qcom: sm8450-hdk: specify WiFi calibration variant

 arch/arm64/boot/dts/qcom/sm8450-hdk.dts | 9 +++++++++
 1 file changed, 9 insertions(+)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-sm8450-hdk-l7e-b83e53ef19ed

Best regards,
--  
With best wishes
Dmitry

