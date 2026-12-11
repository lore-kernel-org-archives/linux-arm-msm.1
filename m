Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003676;
	b=3HTBE4ZX39rQS8iI0VsZFiTg2ej28n4qeXAfvh0ecvONBbdwKUC+nFEu3/eR8Jb0JS2I
	 7AP4eOoc79j6+8+QUuzdSssWTtDaN83ACBv26/zacHjLrYxjyieij59vCb2H6VMTPSGXJ
	 YLIzSFKAEk9Ouxm/Ffod/Y9t2cusv1gt6kQXHjvMHQ3cNcuFOfML6drdVNTF/hjtSUAKd
	 gjDeLn46mniTF/ZyzHb0tLfpnme4NB0M15QCdd+rU92qi955+coQmcedyzrAKjXJnbyul
	 dcXtDKsg83w24s/Q5ChtfIkgoxD/w5Uh72WkxxU+q2QhB7t/Wx/02mElurgw4qLrmFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003676;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6WLOJUhbbmGfw0lN57nvmz0epv3ji/Gy/18YlIF2mkw=;
	b=tz9uh31Gkyppyt5oS8vVihKHqSMzaEIcZG5a+j+E6gzoAY+2fpGIL4qGWHGqQ3K7QcLS
	 8Rkf5Vs3ZN4KXTbuZVBfzRFpMUsEvGiZHJsPg34v++0m2Qkih9xrlhq0pXZforoX8qFv5
	 vvPmKQjo9K3XSxMHV5BVjkzm4KHVRX0wTAzB6nCkrs34wzDBMV8QufNNy4FforlWwL+mZ
	 /hBxJYW46WkxFo0gEacQaJxQZesupJHvxQNGLQJn8QQ5RNxXMKwcQNar8JAfOKGFTo5o5
	 ta/jQRZzf2J4Iy4cSfaUnRhZBw8fZuguenlOeIpsaAOIpZnAxkTF4eU3+izZaW9EsOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hlDAZAGw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AGj6fYli;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E38606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E38606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hlDAZAGw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AGj6fYli
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvMhN896974
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:41:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=6WLOJUhbbmG
	fw0lN57nvmz0epv3ji/Gy/18YlIF2mkw=; b=hlDAZAGwtzpusc7oxHbDcxDzI0c
	uL2l1ePhqqJ/SHaLIzRCPZ05uabak8gdOlwnx8V4i3BCN/nw2rgM5Efvo8E5iaKW
	mikIv0aX9hV38ZIwUDnvu2mHbLbYQbzwrRZXMZUQZQC+kbuyj1Vc3FOZftWw6Y4p
	6Vu3Fe2NnjqDTBE0ex3+uTQkT6J+PJoaNcM0/6QaaDcXUNXzayfsqixYtXsu0OS7
	g8UXOaZgu3M4oGKBX2MmI5+2pccuhhamQbu97NqnHa7bfCcPpTTmKz9gRl7PqP2X
	Nqz+KDnr4paAvTiZmqKk7ycfH3dSzSW2qL0L0fs79zcEtjtojFnqVuZDmRw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt920a2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:41:15 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so659316a91.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 07:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003674; x=1797608474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6WLOJUhbbmGfw0lN57nvmz0epv3ji/Gy/18YlIF2mkw=;
        b=AGj6fYliBm24XLHiRZcVJ4sJb9NIf8EhjlsWZHWyNRhWsvBRiNh1vDyXoRcTIKIWgb
         6e8sz0N6PWAJivl7zM+qbArHmim7UY+ip0PRjQ/9SNNJSpGH7WoW/1NEGR6TizRsCVED
         sxkitrveTB6PA9KI20dFrkXQNj6tSRGbVo/l3O1/PC6F5/j0y7YsDsknSUydif079xLb
         W0/Zgna8Avhu6t4+Epb50LyrnCZUw3aIdxJPFbTGgtgL3T6QN0e6rRNWvXYU4d+y3EOT
         33DlBzJsgSoxWWNYMJTV0dmHKe2Sav7Lolbp5kcl5bCP2qacYum6JARP6ieAdqH5XIA+
         gW9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003674; x=1797608474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6WLOJUhbbmGfw0lN57nvmz0epv3ji/Gy/18YlIF2mkw=;
        b=cLVaHQEp63OTOLB9Idtu+W4+MfdOcPShZE40T6SyI1q73b7sjrJpwXnFMkYd/hBwn/
         qV9y6HUrMwzp9Syl5HY6Mq/vthNIScK9dO1YNtjQFcvtG9syZae1AhKRre+vj9D7ww/U
         YZCUI3eUOW4B/AVvmfkKfbjzuRiSaKQDExIOZ249z7vdsFj99+/GbfLR/dhNmXm9zj9m
         8v9fPRuZtVWEbnL4JYdivv6OsDczCfSy0B0lLEt7nL8VDYU7SgL+FMNrvC9BkH2NvmMR
         kqE89Rjbqs+kAKG/99vMiReNtGr+a1cNszqhJdoJI1q3qP5HmR62b1+/PxrscD+hY1p0
         tF/g==
X-Gm-Message-State: AB4q+uElmlJcPT5pOf1KX6QquoPAZxQxfjRWHNfrwZXBxFlmfOkPu8R2
	PKehU8CD7z144voa0UgEUVdpPcRFXyM+V7sWcsvFq0uKhOmlF4m8I5EcmkOhqDopl0pJONk4QlE
	ZYx+g5nj7GyFSa180e8DqLaTzB6A8QkttZiXlqSeVx+r+VP8WnBM/dC5F4I3Lml0WprcK
X-Gm-Gg: AZFdTZdWtOGYceBMEnlr8oY0pjwVlC9QozzpeELT/ZGCPugXXJjX7FWkkjHEVPOGuUR
	bhh5hOuuSNUwgc76j34bl6kPNUhqYXaU7NSGvmglEZwYej9vImiZ3fTiHb2/8iTmzCl27W5xCFy
	9k9jbCZvEGd+93Uqdp7MzQQNJzP3J4BKHaPJlVYlWvol8fxVYygIhg7ncZ+7nLjOts3RzBvY/I7
	PJhoXYT0OZv6Zm5NBGHxzqzXEF+xcsxRxUiHRZBs73nEKB62IYnsgkDgwMB+Y1G+Il0IlhSga8x
	CECMIMCqVH0OGSCqcnbqsq4HSBsgrKF5HrivJG31fc4QJPpn1IQBhMphPhiU0ni7HUBbGI5aaA2
	yP/7MGMPL+0AdeEpfxkacMBS5cn+SEjESzoif/eP3Bt0yB6BAasWqwjYLmsMtNl9K5Y6uZMCXXr
	aUvNGmjP8qzIPjoo7xx6+olxRAU8BvZ0DkY/zZdEs+tJDy4QBctMtQhGBS
X-Received: by 2002:a17:90b:2e03:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b8ba801df0mr2516191a91.25.1797003673727;
        Fri, 11 Dec 2026 07:41:13 -0800 (PST)
X-Received: by 2002:a17:90b:2e03:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b8ba801df0mr2516170a91.25.1797003673194;
        Fri, 11 Dec 2026 07:41:13 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf002b59sm4158904a91.4.2026.12.11.07.41.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:41:12 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH 0/3] arm64: dts: qcom: Add Qualcomm Seca SoC and Seca Ride board
Date: Fri, 11 Dec 2026 21:11:07 +0530
Message-ID: <20261211154107.1309815-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
References: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX4MjSgxDD3pyh
 yhtcuhbZAmLlX4txwk/rr1mbayqW5TjCfnos3R19zNw86cq5qGIwcnLPk5Sfn6X3DlFVQk5GJ/8
 36KCOaaNoTh9SQ4rJj5pG4miAtzPhEk=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c199b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=vwfMB_MLqyGY4CPKKY0A:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: BgJTsuXlhCVUqzbVZ4VZHnhkvLLVBcL-
X-Proofpoint-ORIG-GUID: BgJTsuXlhCVUqzbVZ4VZHnhkvLLVBcL-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX/ZQ7gdhJhlsy
 QNFkKiO+H2Nvq40m41xOCuh3sci83RB1Yo0a3GiEKd2KVQK5AViY2u9TnMzWXcxan1JaBSCJjGs
 CmouTMpIzFGi6QY4yKY/DNvznO6bPLmwvhL01AOf6F8nAkYSMNy7i3pDeLRnlZutAC8AJhMCnXC
 wbHbhClNp9a8z/L8z11Uek3VfiU5I07MYHwIBmB2WvQ4zaUlxuDfNSvJiCnWqzpvSnI1nCeTDil
 OK7Ewxa3sQ7Bth+XdxMZCxFptBOiRtKFsqrbsSIWJ6q6f4pAn47Q4c0b1x6h7l9SrmwgFAEM0Em
 C+yKL+ZonXFaH+wLxQXmnxM1l7ETkW/1k/0irhq8Z2zyxitMPAsfesY274wSr0SZ2485JV1av65
 t9ZKsGl2pNH7DeZjf3gPy1MHxUNxyIH33Yb0glFUnBaBdB5ZQTjGJaRdtv60RECucjURibiyTct
 DPUlA1UDiF+AgKt0PMw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110062

Superseded by v2, posted by Bartosz, please drop this one:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

Yadu
