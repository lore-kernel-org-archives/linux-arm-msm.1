Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148528;
	b=lbro8KX6WhzCHK7wwi7Ep6uasNzKE6foXgZT9D9fCnEuGtwp+xhreBiuNQ8KLfGjHIi7
	 3MN5FLGwTDgMt+BxFGa1s2+g5fwZWtJuFRZVRK9Rsfx7BHyFWt26hQZeidU5khNq1kMvP
	 WOaIEkoKAwFtDfeFVes7J9A+uW92oOQDiyrfIEEsYfp4xPlAkNUcRJ4aSMYWwVP6kmYZH
	 9/xTiUaYzlVOKqNgLajoeSXMLFrT3unlKETeiUzK8FHYpv3n2+Wa16N4EEiGFw6fARVfj
	 4oaoXXr1tT2yWnuP7ik9DVKpHpQDErfnDGkcD58mqrK3JSV7+1OEn9swKC2KIMIsVYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148528;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fnBCwdMLrhz+NZo0qFR8eIIiv4rxoQ9AAuao8mJr5t4=;
	b=NUjvyNKMsBdNkDWd7lsBk7qlFihb31wf04D5Ct/BljQaq//Tu9l+SPrOCK6brbTpK44M
	 /Wj72J18FwdpNqCWOvIGtzmbhbTgTXJ1iSTJDoOPLp+j8WgCpk6CyxOQyeo3fFGwNO+F+
	 NE3tMaQlODlV1VEGJ6q/llUIDYVa0dR0WN1sL27LzGT4SMd2VVtiF+YwROUpnYvMVN7QP
	 q878y8ePGh4UbM47/DmH5+RcQy20d4roPwfs5ftNqFaJUYttPB9SdivlLLG1SdViGBPlx
	 2h0Zcvxv5ZKEKmy0b5cdv2Bl5GUIURYvXe9jblNCotlYeuyy00f0nXGdRURUVzz5bRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HltNy8Yf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="X/8gVd0b";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC04606A68B
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC04606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HltNy8Yf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X/8gVd0b
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCNFCCn3798094
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fnBCwdMLrhz+NZo0qFR8eIIiv4rxoQ9AAuao8mJr5t4=; b=HltNy8Yfsgk12lMf
	BeztzEJOc7QK3Ro4/XxHY5/f0XODfhg8B3BUvPeoAH4AuJQAK5TJ0WvvCu/+izLo
	kg2C6phEdjeaIvU8VQNUhzjFvqtG9S1XC5XaS09Y0J5ZOwlMfLDxlDfHMGGaOqbm
	F19lx8/FsCrvzCrVTBi+frBMZPrzVX5fhSHAfP7sd1sZjr2lDfFF0LkZpKxrinsF
	iWMP9wrAEgq4Ywczn8PNJRJvv1iu3vFx25CsfrIeSCph37guETH3SNiXGAWCcLJF
	D8vZm4yHcqHwvW6F9YdjW6fjlJW9yVuvYHv/n5ZZjSgIMXVVELPkSgpeEn6xDHqO
	NZHKlA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnt8uc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:25 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso2961198eec.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148525; x=1797753325; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fnBCwdMLrhz+NZo0qFR8eIIiv4rxoQ9AAuao8mJr5t4=;
        b=X/8gVd0b+AP2Hhj3kjYjYh4kE+X9FMGWo2cUdvPHGXob5A61QUNKnnacQKHd8mfiFU
         cVeHm6/gWBb7ftYjGzBc4YKHzqtes9BKrszaNd4fsSsVLoNtqFi8l9UHSWBXFt7CvIDt
         0ocm01d+MQofK69shE32Uk2T1vbI9Xv2mE3LIUO4+E6sZThltsvmbCpFITNTgNTsEARJ
         mAmGTNu8oKOo4SRykOQqhp2o6zg44HoJOLiDNDynHPLjGU2YxQwTsC9SpNATfUBltARj
         FdBwV+RsXd9GdAK3oAS9ZtnebZUWtvj4QguLY45sEWK1vfdTUUhLx2RIh45l3a00wI8y
         M8bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148525; x=1797753325;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fnBCwdMLrhz+NZo0qFR8eIIiv4rxoQ9AAuao8mJr5t4=;
        b=U8FEaP7YW7lz+MVZswgQxaOIQ7QWPjTEr0e9ClUISlV/3GX/dH+b5yh15CmIt6dkPw
         LN+MsFLeUWPW+/Z7zJf5RUo5Jd5w5WWaASAY2x7FT7EVvsJ4WyelkLIaXZvtzHgnqGGE
         O7ty/Xpru4vppcxLQnKB0r6s86tFRG2FBQQWMsgwtHcixRFLs6yTi8T3cK4GJYZUQkgd
         L0/3sx8agWKSw/1MNQgE1WKXrpYCY0+zpXx5lOR2Dz0KDL31NNjh67pFl/I/C8/uTWOO
         jgckOl30/GoznDG0tpEBjk8yiIKHeKpKWD3eDFI9wXoJZs8ec89oI8uRIoKXSNeOnNFu
         Uqpg==
X-Forwarded-Encrypted: i=1; AL+hErHDOCGifv2TEKpUJZcbXIbCNmXpGKj6n0aD1cFG3uiNFqaBoS6gDYVr1Dj4UN/npKJBpwyzf37ncGV2PrEo@vger.kernel.org
X-Gm-Message-State: AB4q+uFMqHhBPWI/88x+QOhMoww+IzLzh/j8TbILeRaBQshtfA/EqbRm
	TM7M53uFjA+HGVacYwUWy3QT0W8qY+5D1zshGhkAtUicazDCyfqsEIBXmKNigmTpfFCJhugX666
	ADtgxrHQD+syXI2t5LXYO70zw8rfxe5z8LvYQaAEq1t8btTYWgEnQ6GnLJrxWE2Lju+MD
X-Gm-Gg: AZFdTZc1VSLVSermdUWHzLzSLJq1i/tSk2NGxn9495H+fqRd5pM/D3FgXlAYmJb/bo+
	ANyzqL/4OZ8NsUzfpc5eSMmDOVlJMFIZrdQ3en7jtC0BgriOoCrd+AjTL6uyJPVZXz0wP8/B6tQ
	UyqfPHzpNaWOToSqGiUn55CwNW9X3QiX1/bV+JKMLMjHZBAiWHpY5BjjiiiqSZOsq7Fq6Ztqvx3
	McpD5uDfy2C3sx1IzCY8Da99UxrAtQB0kE2iWpnU0twfnToyjXVizK3ulfgK2YInnLOo/JE4dau
	ca58q9NTRVUM5Sgizk4YvWChl74MUZ2XnBruWXfX26JBOD75+rTGWL04bgSpYsKq/MpLd9liZxL
	jEPw9hMz1uf+bjPOd9q6WMNcve8+0QhQBFbBW9CM8v9vx4NKgdvIOTURLSiDjsliRD4kk2u+k2I
	k34KA=
X-Received: by 2002:a05:7300:6147:b0:385:b8f4:756a with SMTP id 5a478bee46e88-389fc912a6cmr3970179eec.12.1797148525163;
        Sat, 12 Dec 2026 23:55:25 -0800 (PST)
X-Received: by 2002:a05:7300:6147:b0:385:b8f4:756a with SMTP id 5a478bee46e88-389fc912a6cmr3970152eec.12.1797148524699;
        Sat, 12 Dec 2026 23:55:24 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm28588755eec.18.2026.12.12.23.55.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:24 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 13:25:08 +0530
Subject: [PATCH v4 1/4] soundwire: qcom: set clock_stop_not_supported from
 all peripherals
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
Message-Id: <20261213-qcom-swr-system-sleep-v4-1-1f94cd0d842d@oss.qualcomm.com>
References: <20261213-qcom-swr-system-sleep-v4-0-1f94cd0d842d@oss.qualcomm.com>
In-Reply-To: <20261213-qcom-swr-system-sleep-v4-0-1f94cd0d842d@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797148517; l=2326;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=xgyqHqpJzHyGgl8qWkYokaI/csVDMyDKJcHXB50r0h8=;
 b=VRoaw+hCEh1RUFaCISMi/CBkOiKCYVdyuZ3IXfMVo7P0lRIofHBUMIXE6PFp2C+EPWteQy9NW
 FuhnEzbxCUCCMkPYplyvSmZJRfQ7m6vIkO2SSO3KNBc/du+JvYgT8wJ
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXxfQAF9/bjd/4
 YAvNJ3V6+OOAt8k2UmOnI1tAtgHYg8/XYCCoI3+D64DRj5cRercZ3F6eOpyy1h56xKetxs0aPtx
 BHiSZ/mo9qAWsn8ZCXlsC9Gd8zrHZY61mRhhyFHxq8tLEIeiTZoiFi45k94pAw2IsvYsJiVjWTM
 CW+CUVbuq+XD5eRJu/+MU83os2VgBe2NO5IMiyqdPT/z1OwuLZHBdxT6Y8SPj0tAEXm6MfTVRxb
 wy/opm3+9GTdKLsq1D1QG8DOF9/DRg963l9A+OacSBrTJgjm3xagL3KrbLzfg9hxnP5PGcIjGXT
 CZxh0OglRrYCQ6KLd8hh/s+pil6j+Kd15eZY+7eMH19xOh/RO/QiElQMhRDLeg8pcS2muLWBmEB
 U4jS5INWEeyyW4mWXyjVC4nb3H3qODhevk+fsDVSKV/eYru1W3y7A9T6oYD2c2f20n78tbYleNA
 bKrjA2AW+S15rSgJjow==
X-Proofpoint-GUID: BXO1iKG08c2t9PCPbAvP4yWx4BrRwcz7
X-Proofpoint-ORIG-GUID: BXO1iKG08c2t9PCPbAvP4yWx4BrRwcz7
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1e4f6d cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=CAYhOliHsrBgAEmMGqEA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX8m1RC9mb6Ty4
 ZdYet0y4d2miIh0UoL/KNfhIRT+61X2vy+c0dX6nwLiCznNJ/MduJKKl1oYtnNMW1gB+e/yUciR
 k5Qe5ACCxRPIds7JqG/9wktgTnR6XAo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

qcom_swrm_enumerate() clears ctrl->clock_stop_not_supported for each
device it reads, and sets it again if that device only supports clock
stop mode 1. So only the last device read decides the flag. A bus with
a mode 1 peripheral followed by another peripheral is then suspended
with clock stop, which the driver does not support for that peripheral.
The runtime PM callbacks can also see the flag cleared for a moment
while a device is being enumerated.

Compute the flag over all devices read, and write it once at the end.
Keep the last value while no device is present, as before.

Fixes: 4830bfa2c812 ("soundwire: qcom: set clk stop need reset flag at runtime")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-265716@kernel.org
Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index ad28a0fa345d..9788a3727af5 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -723,6 +723,8 @@ static int qcom_swrm_enumerate(struct sdw_bus *bus)
 	struct qcom_swrm_ctrl *ctrl = to_qcom_sdw(bus);
 	struct sdw_slave *slave, *_s;
 	struct sdw_slave_id id;
+	bool clock_stop_not_supported = false;
+	bool enumerated = false;
 	u32 val1, val2;
 	bool found;
 	u64 addr;
@@ -748,14 +750,14 @@ static int qcom_swrm_enumerate(struct sdw_bus *bus)
 			((u64)buf1[0] << 40);
 
 		sdw_extract_slave_id(bus, addr, &id);
+		enumerated = true;
 		found = false;
-		ctrl->clock_stop_not_supported = false;
 		/* Now compare with entries */
 		list_for_each_entry_safe(slave, _s, &bus->slaves, node) {
 			if (sdw_compare_devid(slave, id) == 0) {
 				qcom_swrm_set_slave_dev_num(bus, slave, i);
 				if (slave->prop.clk_stop_mode1)
-					ctrl->clock_stop_not_supported = true;
+					clock_stop_not_supported = true;
 
 				found = true;
 				break;
@@ -768,6 +770,10 @@ static int qcom_swrm_enumerate(struct sdw_bus *bus)
 		}
 	}
 
+	/* keep the last value while no device is present */
+	if (enumerated)
+		ctrl->clock_stop_not_supported = clock_stop_not_supported;
+
 	complete(&ctrl->enumeration);
 	return 0;
 }

-- 
2.43.0

