Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036972;
	b=dAfsGAimP3RpbKm+Ru7IBgwDN6lPCKut4hNyJPyVBQ5PiSJUMcpqxdnGctAoxj9/l3CK
	 cy/j/kH25LmJdWk4o15UuGSIfjlQzN+hnlxk/TEkT2uAkqOilV5Qw4mNPe/kps5te0GrE
	 cPs9KPTmwINiw3+PkHno5SwiVNnxN8Lh92TWimT/FivD9w/Re59muxm2ar7etoK1ZbQ7F
	 17GAwVmbxRNLgZbewzKLRFsJsMpgLRqTWbDig6lj3j4QLGjTYsjrCA006Msvb9zzN0pKQ
	 9KnH5JfLQsMg25ZQsqmiXyOS4c7KTrT7DJYIwICnklxtq/SmYQIOmhdN+8cci/ekTbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036972;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dGiDfjwfbNAY2l91elmhMlpaB97OCyKnoisQ4O4LsgA=;
	b=0Et5MRPHxLjxlbB/XYkqsh/VbrGqu5G/YA/PYpP8vz3J+j8Gt7OgUY30+DCttHKWf2EO
	 pF5kL45qbnPdkdNJWl0ekxym/kuSUOr4l/V1dQ4/VKZ/CscTq7LPQpLmPw+f09oyW+pu+
	 ZLAeYS5ZzPlR2cXw3lCxizFMxtD3WsCeeDc9vY8cEiUVKiF1W8HCQjxxsTVlOeocQt15N
	 NIqJmDfSQYJIvJB8tbw87iMpS1dPM+rbB6G0CWUlSGYatVcMGN/30jNYDWx4hX/m+5/dp
	 ldoXp6Du4QR+VywlPEqGHNfRRUyu2Wwc7QENsrpcPGsl0vPqw3BdJcPznpqWTv1iNQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="DHc52Kq/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A+ZyiYYf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D11606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89D11606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DHc52Kq/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A+ZyiYYf
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UreP576004
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:09:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=dGiDfjwfbNAY2l91elmhMl
	paB97OCyKnoisQ4O4LsgA=; b=DHc52Kq/ZKOsC7Qhd2VnjS02rzniQ8I0BhVpL/
	mmWHiOsUNFpImmbC1rDnxqCw7Twfcp1ybKemLPKAATZvTbwjxagN8VyMJBqWxf1N
	pTK7r/0HIzFbNxv8t1oXhItQoTcdxvR2DLnqbiZv3+7/VcFnW0Z+kkKoQVVvbHpb
	1BPWswWdprlPRYWJK25H0cCvOlAcFrnD4EvFe3GU5tzikc4FEajILYNt2QOuF0/U
	XsuNZ5Ptp8sHiFZr2LTB5plXWqvHRxH3OnEWC70rsGXDbM7Ryn+ClMypQrcb4xUg
	xi/M6d4tKMT5zUrcOBTHAq4mMmjrLLHL61UraQLp9B+6mGlQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrgxb1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:09:30 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b3ad0823c3so80407887b3.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 03:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796036970; x=1796641770; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dGiDfjwfbNAY2l91elmhMlpaB97OCyKnoisQ4O4LsgA=;
        b=A+ZyiYYfjY8akPSCibDkmsIywO0lFzRUuYq81txpCCQAz1WbEgm8tMGOoYwvLV2Jg9
         WOKyvQTUJqjaGIaOQqG6A6We21jCvtCSV0N0zZrMCjepZfHM7ta85wTrf/kl7Pa8Mdpx
         U5jnkq/+YYgfzHFteNZIPvVgB43zsqP4pS0e2wROH3ahG3vOtrCjXjTZHKtEJQ0u+dXv
         SCUZQjTKITYignzrVPSKxajE5khrvnj5z2G7WWOyczUMEaLVChAj2jPUmQcAVAIa7EkS
         zjxvrVgu2IcAh7NeO083LLLI3vh2KKnq6r4GQKfX1SzpoV9toon/gLWqirPMHK/4JQuP
         9erA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036970; x=1796641770;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dGiDfjwfbNAY2l91elmhMlpaB97OCyKnoisQ4O4LsgA=;
        b=w1w/sBVlh/5LZqO4dub60KBcHZb+YV0/39wmjvhlO6zobzx1pUPhH+mrrdxuFaVdPX
         mVUw4cVDwvSNJGH/quZ8JVbgEY2yNF1PMfHr2tWuOwue0uehJJ+WtqdMuYTmL+RlPdPo
         bqKw9/iCoj/ymmlr4s9RFzqlPdifdcRBVHe63sHEIUfZjG7W93tpD+y2KyNvaA+/8bsK
         /lGpvolPaZ8vwByKaFkDu8mU+Rw0FvwLJ1qDsEjNJ0A1t047USDLYCubxshlouGJScRN
         tsamrSt86AzhLlGb5r7hmBBCXJVl9BuO54mU4+e3IHCUnitCFtHa7STrRn8cAdXDPr9W
         5HSA==
X-Gm-Message-State: APuU4Z8CdgWbCT5FaUjXK59H2VwOSOp++KtRzSu8Gx3zHKoLwx4yyb/A
	GYZSSF+vhYN9SNZl68D/v7RAPE4AggDatR7ZTNS6NRUUSGhNJXobZeB7EfhRG3EIrAGPLmAc21A
	bYkpWZasSvIKnb+/f/addcUF9yO47m2QMiawlyC/DtThMCjI/t3ElIkG9E9PWifh4Bz6tUSogly
	4v
X-Gm-Gg: AZFdTZfY846CdytBm75uInhP9n1WrFrdeormf0NdsvZkWTgFeK3bLoD4zN5URmX7LNB
	Oz9ePLcK28hL5bdmboJKos4V0hginorS6Q/r6V40XcF68XhoNQiqGMIfF6vP82p9uvvBHRWkzrR
	5USMxLCG2Yx3HzEvgAU7vwPAVLwt07mxreNxYqaN+gQI2N4Gf8JBNncqraSCxrjc8bQE+98/lIu
	Z7i6VlDSa7Y+ZNzQcK1WT7JiPN0Ghdv2Eo8hyNX3bhe23XsvOCKfLR8RoFlNS+CD41NCrmd82vi
	8p0X/m0b6e6CN+IaLictiUFsK/raef4pAm1vdC54eehpEuaR04XMJGFBzUxvYuMgtQlVq7W8JAU
	dALnS8Zz1JwQtLcAOi5dO982Ro75bXoesrJ3Iu+1ZhvlrhwjOj4GzRJ9glozWnHBLtzFb82IvGl
	wRb9qYfcioHkVku4SWgcxRGPdvV0FQqJ9eR0wDV/rCAfrGlEb/c0XuTykmGhOm2LU=
X-Received: by 2002:a05:690c:3010:b0:8b5:6e9:2182 with SMTP id 00721157ae682-8b52050223bmr148583077b3.58.1796036969658;
        Mon, 30 Nov 2026 03:09:29 -0800 (PST)
X-Received: by 2002:a05:690c:3010:b0:8b5:6e9:2182 with SMTP id 00721157ae682-8b52050223bmr148582967b3.58.1796036969081;
        Mon, 30 Nov 2026 03:09:29 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm70111259f8f.59.2026.11.30.03.09.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:09:28 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:09:16 +0100
Subject: [PATCH] soc: qcom: socinfo: add the SoC ID for QAM8787P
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
Message-Id: <20261130-seca-socid-v1-1-cb14ec6a2c17@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAFtZDWsC/y2NTQ6CMBCFr0K6dggtiEqM8R6GRWkHnERaYYCQE
 O5uATeTvHk/3yIYe0IWRbSIHidi8i4IeYqEeWvXIJANWqhE5VKmCTAaDewNWciNrTPMpLFoRSh
 8e6xp3sde5aF77MawORxPUWlGML5taSgih/MAx666bP0WmfVOLKL730ihC/kd6GofLLADVOQsu
 YZhUpBAdk4yIw1e85t+eua4G/Vng8ThPES5rj+Hon315gAAAA==
X-Change-ID: 20261130-seca-socid-6cdf4e41cded
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1842;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=9y4XvJlJ1d6WsGDmPt3CDaOKByPNdpm0e7dQsFlX4TM=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDVlngWMb3AnTJxMrI6wmyk9esR+jH7g5QRQDq
 Px6ahxwOP6JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw1ZZwAKCRAFnS7L/zaE
 w+6aD/wIokT4QYZWBIrRq5yX0j1W6Xhp1mB1cxz2XglkqHT4ObOmq79KZE8dRiPrYrDxBRPCaLI
 gs510GyTiWDxhZSsEIIWMpkkeGm9dKp6OA59rwDQFLFE5mr17cFO8MR9FI98BosyKR4Aoyupa/4
 BRJWFaP86dCB88AbGOk2b1dTGPX8iUIpsu+zcPEwjBD3h+nfye5uLX6Dvcbk4OcFp+APPC7zaTX
 f2RxQYBdj+QRUd+wHozF4/MgCRzOx12wFWrOn8vFeg+/oPPBP6xg6cVmVWUlpWOK2bk+Llf7HN6
 oc94vw3+SqHgz9Nm8W+sHnav+jXCa+I33iGM+CxuIEFkyqlz9JL4i1cG3I0ZKGRI+BOzkryyOTA
 dsJuQeW1xWwLb5MAGV4klSxGpvSwIBW39EaWVbnMPbEXCZYwjR4hzgSTzvWmleaKDG6XyNMh6PQ
 2R1E3+AULQzqHmuUw0+6aylMtgJD6VS1B7ATQGOk9fydu/GrTPBmEwbv7PpNlZe27qSBI7A0nbK
 6N1OtHdSThsIalEnI2pGx3J420u1w1nwDXlHfo6Dfehtmhqzuo1LMSLT4AQnpjV+HLiZH03LJ+E
 AWU0DbwqxXtpW8nQM5A6hDdKuJUOTOgpNYyeLwxJzRfvjrH/61mYKt/1RJ6+hXxuan7lYMWj5/W
 zoub20PRnA/upSA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfXyy3ekQP6suua
 AnDEcqwjLQKJ0PIiBxBWrVoQYuR/ax/HEHMFt64M1wCDmV7upT1JXOiXNx6ecGTxEdERJGy2Bxz
 0Syz0Z7oDip4siGxt1bXxFRVtkYVBz9RU10EBNd53Se5yPVVJB87pLX6v4yC6LMNsK032Ady8IV
 2Jd8RT3A8mDhqzy06BMuqf/BOObnyd1HyLHCrOo1ro4wuKCX2j+QnwjKG8kC6Jtkrjynl//LlUF
 9pcE5/lL6tDDpzjielCr4zAd/aGgLYuf59+co8X3ZzianEjK0b/ydbmMQRIuPHc+IXe+0F+OiFI
 Tl5GI0RUaHx7Uh9RMI45OW4WzWLlUEnS2X7b8rxYNWTMYO5zeqR7PrCKv7NHy51lZqWNWhCOTOK
 U+86wkJHmqivseViIo2c0UpNOjJvleXz0cYtVYrkqprjTS4IjMxkSCKEfDBtqkc/FTQDYyZIvMC
 TWnF7t5PHO8SUVApH5A==
X-Proofpoint-ORIG-GUID: U0cBngHCpE4l-5MAD9SeQlHXOF7FR37l
X-Proofpoint-GUID: U0cBngHCpE4l-5MAD9SeQlHXOF7FR37l
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d596a cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=5nlO9adPwz4LXIybCLYA:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX/pxX0Nv8SIeo
 HVlQvJKGVf3K/Xp8J6MFYn5RuhJEm1UFGwJRmF5Bx4LOlS1Z80PLNdjX0Yz7OnPQSlP3tNEshP0
 vYN0XM/+de83kZRkoW/Ic1capAnDmH4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300044

Add the SoC ID for QAM8787P, the automotive Seca SoC.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
This is based on Krzysztof's changeset moving Qualcomm SoC IDs out of
dt-bindings and into the socinfo header.
---
 drivers/soc/qcom/socinfo.c       | 1 +
 include/linux/soc/qcom/socinfo.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 68148defb508573d3da24ee9c76e7171b33926e6..d141188cad3ce76ec9407e783523955ffd121855 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -546,6 +546,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(CQ7790M) },
 	{ qcom_board_id(CQ7790S) },
 	{ qcom_board_id(SM8950) },
+	{ qcom_board_id(QAM8787P) },
 	{ qcom_board_id(CQ2390M) },
 	{ qcom_board_id(CQ2390S) },
 	{ qcom_board_id(IQ2390S) },
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index 317dcc26c504bf53874b48421f3586b8f8064b8f..1241a26008b680b70e7df84bf75d49b7d43dedab 100644
--- a/include/linux/soc/qcom/socinfo.h
+++ b/include/linux/soc/qcom/socinfo.h
@@ -187,6 +187,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_CQ7790M			731
 #define QCOM_ID_CQ7790S			732
 #define QCOM_ID_SM8950			735
+#define QCOM_ID_QAM8787P		742
 #define QCOM_ID_CQ2390M			756
 #define QCOM_ID_CQ2390S			758
 #define QCOM_ID_IQ2390S			759

---
base-commit: 7922eb284658942bd2414df2536cadb2a1d7831d
change-id: 20261130-seca-socid-6cdf4e41cded
prerequisite-message-id: <20261123-qcom-socinfo-id-dt-bindings-v2-0-4504c1ce869a@oss.qualcomm.com>
prerequisite-patch-id: cba901b3668891005366e6c699866823187d2e6b
prerequisite-patch-id: 165b8370594197636821e98c434c0db01db0f953

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

