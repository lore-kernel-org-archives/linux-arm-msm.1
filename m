Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612787;
	b=BbWFqpAJZJn3wrYnRnsdw1rdL4JJsGFcJY1nJD7GrTyXxlyq9Jd8XxofMPlYtgtNdy/M
	 ezE68eLnl6K5Z6TVxkRqP01tAMJzw8q7KQa/JA3o/9LyXdlRHI2evUd+e2RFo1i5Tg0gg
	 TuX6aKC9/Li5LD2s8WphoFDz47oV7wCXOUlbFxE18+j3z7Yqb8kC97ydeoUmjJ1f9/Gk6
	 29bUF30HrPDmM8Js+86D925FCx2EHjaeis3iwnlnUGDMAnL9mnN29E5n9BqMip9CHsqXY
	 oSG05aiXlhnMtEV2Kua6/Ai5Jk4xuVTRSpq8RE7jSZF5Qj1Sr3qfhd5Jw9+ENGd+F5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612787;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xy/YE69o4G8yJwDFOwHoCAx9DfKL9UgLSMtfLb9GAy0=;
	b=Ptfk25KBFmAdi7Wahjc5TewZl4vK9Y8ZzWt9NWTzOBZc6NT2MYtsXpbq7B7l3OHxD+gj
	 yLDUtakDPUziKpI3hFA2mIzP8/2lxBKg7OJ5OJueLtPRtakS/5bnVjHeRiB7n5S0p2lYS
	 iaagQIaVqivpTLw5HvXABCYNIZNaWkhJCk1JKXewnkOoIZU6+ovFmCW5fxAa5ptoJPSIN
	 bRJ+NReJYlCW0N9tJgZYrChIXaLYgDuihckQ3jrrikgH2eu7mQepy5wRWqVWvzQN7OWSR
	 LLep6sSfdLyElFoZZp0Zm3tCRWElvE0KA3ANB3TfiwzqaYQd2HzdkvrLay9d/6d9tfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OJilAB6R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JVyZTphR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B49606A333
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B49606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OJilAB6R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JVyZTphR
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtuaI4041146
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:53:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xy/YE69o4G8yJwDFOwHoCA
	x9DfKL9UgLSMtfLb9GAy0=; b=OJilAB6RilP3NS3SP6BXpI8Pb9TUZXtWg4E+pW
	te4Qp7mmojIpUme+DZQBxxxdaLnu4XE2i9vf0qXIpAnBAwKtbUUmhBQz073hoSKp
	tInO9GvkcA5muarFJWcl6PVFOdM6z/FJhQGb7r9Wjmo/Ietg7FdQ4dt/ngSAjbrX
	dW8omeB0Rf8RH1PlKp0gI+wU/qcgMTOZHpog9zO+FZ/D9xtKATJjfHO6oR1Ofpli
	EWw5sjG08IJBI/aRSMIby+rc5+sVAq1BryVNbtiwNtFP1428mCIq3C4KZn5vE0vR
	/bI0EDMHS+uJN4mowCCn9ODUUOyzonE+3wVYD21qQ9WKzTsw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbah4c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:53:05 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso1805374a91.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797612785; x=1798217585; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xy/YE69o4G8yJwDFOwHoCAx9DfKL9UgLSMtfLb9GAy0=;
        b=JVyZTphRJPxLXhN3IrEPaP9u7DtzqrSYLWIUgMOB3PQmY2yL3eCIDmK9TkIzytMHA8
         Gld4skUe0UGr8uOd6eetZp0Bylo8ivABus50xtR0yiFxR9Deh0bgzz9ClYQ/fLzykEOv
         Xyj1sXMjCqDiHDYWx7nkLyVB4S1InFvC+MFwt06yfq3Y7+mDgMpyp3D+O40h87lmJsr4
         rihY8dY9J0pzJUKfWZe70Qe908q2WrYZH3gmPa5eJkMJXZc9GsbA+E4MUgvLUxu56601
         hn+6oIDEdvlUTb/gpcHlT+pQk3kV0Q276gP+VLlxMwjJTgb5Al/k/4/PJ+1OHG3hL91k
         1dsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612785; x=1798217585;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xy/YE69o4G8yJwDFOwHoCAx9DfKL9UgLSMtfLb9GAy0=;
        b=AKQK8GpRdJ5l/mPUZYx4Obf4WSsVdA5fhZ8sORfabMAEyHTXrSIQ6dLfGRGNS9th7e
         8W9Ibf+RIfGpxe/3gpGWHadxXhnZ8dbviMMW14+wAneN2gH/+Y+JC0bHCca4wgyRzxyz
         2PqW0KTpeL3D3CDlRtDNGPc4LeKG8vHDqd8Y9q0NZOCln464i1OTGeSyI6XelZyIR1aC
         c68anHct5dFVa3XjQVCrHPvTcHfzqo+uAtdjEUNvenXofP46Oy65D6cN7GTGCJzSr5dM
         LevMjG2MOdCVoxhpBeMfJSmOCoSMRHqSJvqJA89ZFU9a29ul0dQJwI5riWdpA8AvrRqm
         Vy6w==
X-Gm-Message-State: AB4q+uGtxUD3CaKaA89jbvydv/m6Agf486V9j+sROmaRa/6HPOQPIZqw
	dgsCO6SNqhiRyoVHTM44Z1H17bvGFQWjk5Le+ucD7zRz7Tf/BwR7VFCLl3ASwL78jQ9rZhA9c4b
	WbovXD8UHgpD5a3OoAx+O/Mjj2ug8m4LWckf9TJqJO/e1z6dC/BYujVxA3A9pJj60BkG4
X-Gm-Gg: AZFdTZefixdOW3VRCZYNsh2rySuzK20Anl6YnZLSto6xG4QlFQuUZ66Q9+mork1ewcz
	vsQV2CS4vD35z8k/Er6QYeJntERZqDlgFohl1NSxqMGm0sj52NOfmSoqZaGu8C0GkZ3g1mgdBbl
	8orkdY6gPibQ2G+KE6zCrcxuztiKlbrGGmVx7SYQ8NIoBwHIu5vcAE1Y+ussIVgsa10VfXkVQcT
	/xMFpaVYWWS0xJ/cyZTZXO0gZSwILoED4P0IWzKXL5PW9wiS68E7is0f2joIYCESpACvJleKeQo
	NYqWHLlG2KuKwo/9uYLw3FsBpHYlBBzlt+R/FIsMKWBcSzdRcHAM/Tnj9SJ85d9vsAC2H/OXkUx
	8nDvKjJ3H4wwWqXGz3vyP1JX12Y6MSFLJLokkGZaPnKfLRp4kgGYw/IoWZyEec6joYzZo+/V99V
	w7tzUeIJGI0u9Qjg==
X-Received: by 2002:a17:90b:48c9:b0:39d:f08e:e6e7 with SMTP id 98e67ed59e1d1-3b98f5dba30mr2520675a91.9.1797612784775;
        Fri, 18 Dec 2026 08:53:04 -0800 (PST)
X-Received: by 2002:a17:90b:48c9:b0:39d:f08e:e6e7 with SMTP id 98e67ed59e1d1-3b98f5dba30mr2520649a91.9.1797612784167;
        Fri, 18 Dec 2026 08:53:04 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c007sm11748102b3a.3.2026.12.18.08.52.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:53:03 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: [PATCH v6 0/3] Enable Ethernet on Talos (QCS615)
Date: Fri, 18 Dec 2026 22:22:48 +0530
Message-Id: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOBkJWsC/02PzWrDMBCEXyXoXAVpLSlSTnmPUox+1rWgsWvJM
 S3B79613UKPAzPzzTxZxZKxsuvpyQouueZxIGFeTiz2fnhHnhNpBgK0sLLhU6xG6hbnnjsEp0C
 bzsmGUeCzYJe/9rLXN9LBV+Sh+CH2WwVF2jTXX2fB6UG0+bAf3jje73m+npKSLhkLoC+JmJ2J4
 eLBooLQ6CQwdcon0Vi2Ufpc57F87w8WuZftYyVITrj2GMyXhgveeaWccVok62/Ej3mIZ6LuRYv
 +CxvK6v9PF01hZ42RFkIAlW5jrefp4T+2yUfDuq4/927EV04BAAA=
X-Change-ID: 20250813-qcs615_eth-9e294256f913
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797612779; l=2251;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=B3OagW8J+bgJi+8FWudlGhTEHVnplOrwXSWwpk7iUFs=;
 b=h0qTqWTdfxYLIJp7XbJYyKPHSsMBSON2KfH9aCq97gMXoKst77C43HFByZsdDdVe9Cm0L2GiW
 ZeqtfJHBVMRC/s/dBF1p4IAiGZjRcCoqjOcp+DhKm5sAVT97be6c3Px
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: inLPXVHvt9nae1TuN_eRhmt74nVIRZ3B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfX/ArAvV3bl2RV
 mdj34VSU+N9b+9OmLGFByvQ/oM0MIfhvvPCnVUeidST33ls+ENAgfHGdT/sIFuq9xDYVVEgxcWz
 3639vxO1phk6COvFwUeBLN+iQpffQ0o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfX5J70qdUFDOL9
 NgBUDpYIWWj+MhfBBrRctP3+Y/40U7P3kSkTMjN+D7TCa+4gjFyciTG2HTKdTijzCM+wMGcBA+f
 lfTm7y3Bev+yyVNzb4X9ZnfGEAMpmSCLHQdnvYdV/mmfft1YNfmVKHCqHIReILiE1oRA04KUxnN
 8ZHuGqE7aSmiNlE6Wejy9gv4f6soQSCGQDdfThtgO0lisPuxFWAvSNlCS/XIgUt81+6qMTbyQ4O
 AT70aEhqq8WivI6my+fxLpkG/lf345xqOgWf4DLQS+Th9VxBv3IFvxq2yaSAt7xxaqIzPn+H0+4
 rYiXX+iFEaeuPXdvHarqARi8BEYn8YqJFGVARbHdub51RIKTDtES8OdoPMLWpWORDTpzL6SHz/m
 iddTRntDirJpAOs+jvFPqKhDj6o0F/jBOj0b/GXX1qoIe0IZOcLxywOhxBriTRi5trkIWd0lW8w
 uTfs7TKSHx/eGnFPVZA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b2564f1 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=3SpMWZbDYxL52N2IT2EA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: inLPXVHvt9nae1TuN_eRhmt74nVIRZ3B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180067

Hi,

This series revives and simplifies an old series to enable Ethernet on
Talos. Talos is capable of operating in proper RGMII-ID mode (with just
PHY-side delays). Therefore, the driver changes have been dropped and
only the DTS changes to enable it remain.

The bindings to document "qcs615-ethqos" are already present in the
Kernel tree.

An additional patch (patch 3) enables Ethernet on one more Talos
derivative board - the Talos EVK board (IQ-615 EVK). The first two
patches retain the original authorship.

Changes in v6:
 - Move PHY interrupt/reset pinctrl states to the PHY nodes on both
   boards: Konrad.
 - Sort board Ethernet pinctrl states roughly by GPIO index: Konrad.
 - Use "ethernet-phy-id0022.1620" for the KSZ9031 PHYs on both boards.
 - Link to v5: https://lore.kernel.org/all/20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com/

Changes in v5:
 - Drop driver changes and just keep the DTS changes.
 - Changes made for sm6150.dtsi have been rebased to talos.dtsi, since
   the file was renamed after v4.
 - Moved the common pinctrl and MTL queue setup to talos.dtsi.
 - Tightened some commit messages, and formatting fixes (alphabetical
   ordering, property and property-names separated by a newline).
 - Use level-low PHY interrupt rather than edge-falling: Andrew.
 - Dropped Konrad's Reviewed-by tags since a lot of time has passed, and
   many things have changed.
 - Added an additional patch to enable ethernet on the Talos EVK board.
 - Link to v4: https://lore.kernel.org/all/20250819-qcs615_eth-v4-0-5050ed3402cb@oss.qualcomm.com/

---
Mohd Ayaan Anwar (1):
      arm64: dts: qcom: talos-evk: enable ethernet node

Yijie Yang (2):
      arm64: dts: qcom: talos: add ethernet controller
      arm64: dts: qcom: qcs615-ride: enable ethernet node

 arch/arm64/boot/dts/qcom/qcs615-ride.dts | 50 ++++++++++++++++++
 arch/arm64/boot/dts/qcom/talos-evk.dts   | 45 ++++++++++++++++
 arch/arm64/boot/dts/qcom/talos.dtsi      | 88 ++++++++++++++++++++++++++++++++
 3 files changed, 183 insertions(+)
---
base-commit: d419d682257d813f6cb7a28e42b35d0edf4ad038
change-id: 20250813-qcs615_eth-9e294256f913

Best regards,
--  
Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

